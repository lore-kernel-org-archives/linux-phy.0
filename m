Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F9E5606A336
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 20:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ckwTTs6U;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=c3NIz05P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FXtkrc8qUw67fl4yf8pG7Oj0SAJEkXE3OeDc07HEoFk=; b=ckwTTs6USUIf/27XMMCMckFdJ+
	jY2e/7dmPPP9dWDDvVbtCzaHuOlgopbKsQaDgJCXlNnBv0xMqt/MmUpY98UuoIb+i37X2M+TSjzBS
	fWfHEg9PYgB7yZrJnSbN2cBz4RU9djTnTEJm2eyKkyTPZAahDEiK8UV9A14Ku8nJq7eau2S5YfuR8
	w/KxOIrwXawYp60zPk6Abk/590fcTby8BiPSiR0AEqOGyAxRuzGNky0m2IPAnSf45sSLiJRNu+PVk
	bC/Ixs/ZzpSrrScyZgkxovn9jim4EPBnr+rhz5BEJj6NznrKUIBM8SJH9Yx7TwqrRmZ4mWScx+XRO
	NTEpuk8A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6AP-0000000BRnh-0i62;
	Tue, 22 Dec 2026 20:09:01 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6AH-0000000BRhK-0w9o
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 20:08:55 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c567aacc198so199550866b.3
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 12:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970131; x=1798574931; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/2oDd0BkXhePqSNaRr9XgiP/Ndw7e+UldDjkcl+ZkEI=;
        b=c3NIz05PzAl+SxClqUvypY5AakgDoBnHx23HJAdTJvBRXTtgui6q/18MLkc3a3oxhr
         20Pz9o2Dso4EBJjmrYtc5F0eBL7F2eq3X514cA4xIbgSZd5x8k7aijHVr1tywhYJLaG5
         2ESI27NyO8T9kBwWfhxSrwTe1x31X8RtJXEL3uSNlN29pl+Q/8tIYnnBdbfZLUC+Y1CH
         y9il6hRzQbP2DMey2yZhy9FMcvYEoYOWsmD6eNy5TiptzZ/K0s2BdsUKB+avsn3saniG
         1fg/wJFYkMSaqUuYcqi8kJUyor44ENnWUd9kkGqDJRosIUcmNsn/ZfHyxO+lInIaOyDu
         ZfrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970131; x=1798574931;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/2oDd0BkXhePqSNaRr9XgiP/Ndw7e+UldDjkcl+ZkEI=;
        b=DQhrSFLtvIPkprRa4KlHjx9UqEYsgZcg9gKkgYac2NZa4qSqjUloHP7BPmpI37LteY
         1vCfXQN5oZAHLw16N1ZI5MvHpjDL8dPt5ptwSyrBQAT4b2MMKNSuK9CuREnxsaBWNLhx
         NM6DZMqGuy3pXeGi0bxJ3Nf+2weFI4UyXVFYytEgGhdw5rppLaPXSv7yeMyHetEa95hc
         piu+50Cqa01jeUAU7OKMuqYpuGv82wLm3fJhMzp5Pa63QQMtK0edZD0g2fFkmBCUwdod
         0EZ+cr5/srUx/OEzwmdizttycfHO4XhsPkv8q5N55OOistOMgempadMUaK4KQM819fQn
         daKg==
X-Forwarded-Encrypted: i=1; AL+hErHJKimh9mWPB1msSAkTuW5FlIWgrn0ZvaHSTdfxkZbdjvI61jecitQVT+QgoKsiU7+bew++VyLgYVg=@lists.infradead.org
X-Gm-Message-State: AB4q+uGAQqLD97k3xwdJW2J4oXC7Tmjp2uSZ+oozYcFp08t0FsKeQgkP
	zuOcakFViQloJR91xnGASUJ/ShqiaTf6T7CER7g9R+ECOJdgh5X3D85C0wFgeM3dDto=
X-Gm-Gg: AZFdTZflQbyDVzoxdWJciihqNNGDcea0CaBCQSj6qHcaph3mq++gFJ+gD4OwfTDmEvy
	dfI3MYdRS8OXn/bdba5RP/dEmmPKhSivhlD3Lr6NB6rcCIY7uj2/1D+NH6e73e6Ci+yGCZbzSyj
	Cf+ZcuPsJc+Oyh+zd5tpDB4PDTq1NQP876HEaxXRr0iLaSG/D3aeQD3R1b1GJpV9MCxI86ztDtU
	8JU0AVMv3iU/Uk0AY2Ypben1vsRCvxG3NRan/VJnUXSx65xdnuWscQRLPXUO0pwvZI9ITnOlx8E
	AraSDxCLms6FXYzKdee+YLt7z0Wq5Q5w9YCNgBmuNAInjvweO3YrxLw+NBG85tpk5s+xDwjXnGq
	NXngeGYuIReejHD8eUoiBTBzKCWX/KdeyK9G7LSfuFP/W7GlnCI/unq1XXkdSRnZk1dcCLbvcVb
	pVU23UZRxjxlrPnVBx/hBCSmnwk/HZ9XcTVpIyJN4Afb0Ah+0zoOrztnTQ4qJTrc81ccQ8nWZbK
	GLGAYoNDlfYG8kG7AoAtlS6965My6d1nTaKoS4u3I5ZajDOaYIADAVilm60fAKRxz9qrKiGlxAs
	RKzA/eOi79mawbwSD9AMeZ/V+TMw3h0n6oTyngW5O9dydaOTT+h0p/RLBcbbZVhdkDI28VdAZhK
	1PcY5i+9/tOD8hRq88uAErGfGdgwSVpVNnY10Vdw=
X-Received: by 2002:a17:906:7306:b0:c59:890d:92dc with SMTP id a640c23a62f3a-c59ea825042mr219394666b.39.1797970131595;
        Tue, 22 Dec 2026 12:08:51 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:51 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:45 +0000
Subject: [PATCH 3/4] phy: phy-google-usb: fix runtime PM enable order
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-lga-usbphy-rpm-v1-3-e94f1ea817d5@linaro.org>
References: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
In-Reply-To: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>, Naveen Kumar <mnkumar@google.com>, 
 Joy Chakraborty <joychakr@google.com>, Roy Luo <royluo@google.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120853_293712_1863F9BE 
X-CRM114-Status: GOOD (  11.29  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIFVTQjIgYW5kIFVTQjMgUEhZcyBuZXZlciBwYXJ0aWNpcGF0ZSBpbiBQSFktY29yZSBydW50
aW1lIFBNLgpXaXRob3V0IGZ3X2Rldmxpbms9cnBtIGFkZGluZyBhIHN1cHBsaWVyIGxpbmsgZnJv
bSB0aGUgY29uc3VtZXIsCmdwaHktPmRldiBzdGF5cyBSUE1fU1VTUEVOREVEIHdoaWxlIFVTQiBp
cyBpbiB1c2UsIGNhdXNpbmcKZ29vZ2xlX3VzYl9zZXRfb3JpZW50YXRpb24oKSB0byBkcm9wIG9y
aWVudGF0aW9uIHVwZGF0ZXMuCgpUaGlzIGlzIGJlY2F1c2UgZ29vZ2xlX3VzYl9waHlfcHJvYmUo
KSBjYWxscyBkZXZtX3BtX3J1bnRpbWVfZW5hYmxlKCkKYWZ0ZXIgZGV2bV9waHlfY3JlYXRlKCkg
YW5kIGRldm1fb2ZfcGh5X3Byb3ZpZGVyX3JlZ2lzdGVyKCksIHdoaWxlCnBoeV9jcmVhdGUoKSBl
bmFibGVzIHJ1bnRpbWUgUE0gb24gY2hpbGQgUEhZcyBvbmx5IHdoZW4gaXQgaXMgYWxyZWFkeQpl
bmFibGVkIG9uIHRoZSBwYXJlbnQuIFRoaXMgb3JkZXJpbmcgYWxzbyBsZWF2ZXMgZ3BoeS0+ZGV2
IG1hcmtlZApSUE1fU1VTUEVOREVEIGRlc3BpdGUgcGxhdGZvcm1fcHJvYmUoKSBwb3dlcmluZyBv
biBpdHMgUE0gZG9tYWluLCBsZXRzCmNvbnN1bWVycyBjYWxsIHBoeV9pbml0KCkgYmVmb3JlIHJ1
bnRpbWUgUE0gaXMgZW5hYmxlZCwgYW5kIGNhdXNlcwpkZXZyZXMgdG8gZGlzYWJsZSBwYXJlbnQg
cnVudGltZSBQTSBiZWZvcmUgZGVzdHJveWluZyB0aGUgY2hpbGQgUEhZcyBvbgp1bmJpbmQuCgpQ
YXJzZSBjbG9ja3MgYW5kIHJlc2V0cyBmaXJzdCBzbyB0aGV5IGFyZSBhdmFpbGFibGUgYmVmb3Jl
IGNyZWF0aW5nIHRoZQpQSFlzIGFuZCBhcmUgcmVsZWFzZWQgb25seSBhZnRlciBkZXZyZXMgZGVz
dHJveXMgdGhlIGNoaWxkIFBIWXMuIFRoZW4KaG9sZCBhIHVzYWdlIHJlZmVyZW5jZSB3aXRoIGd1
YXJkKHBtX3J1bnRpbWVfbm9yZXN1bWUpKGRldikgYW5kIG1hcmsgdGhlCmRldmljZSBhY3RpdmUg
YW5kIGVuYWJsZSBydW50aW1lIFBNIHdpdGgKZGV2bV9wbV9ydW50aW1lX3NldF9hY3RpdmVfZW5h
YmxlZCgpIGJlZm9yZSBjcmVhdGluZyB0aGUgY2hpbGQgUEhZczsKdGhlIGRyaXZlciBjb3JlIHRy
aWdnZXJzIHRoZSBwb3N0LXByb2JlIGlkbGUgdmlhIHBtX3JlcXVlc3RfaWRsZSgpLgoKRml4ZXM6
IGNiY2U2NjY2OWM4MiAoInBoeTogQWRkIEdvb2dsZSBUZW5zb3IgU29DIFVTQiBQSFkgZHJpdmVy
IikKQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKU2lnbmVkLW9mZi1ieTogQW5kcsOpIERyYXN6
aWsgPGFuZHJlLmRyYXN6aWtAbGluYXJvLm9yZz4KLS0tCiBkcml2ZXJzL3BoeS9waHktZ29vZ2xl
LXVzYi5jIHwgMjUgKysrKysrKysrKysrKy0tLS0tLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDEz
IGluc2VydGlvbnMoKyksIDEyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5
L3BoeS1nb29nbGUtdXNiLmMgYi9kcml2ZXJzL3BoeS9waHktZ29vZ2xlLXVzYi5jCmluZGV4IDEw
MjM4MmE5YmQxMy4uYzI4ZDZmMDgwODQwIDEwMDY0NAotLS0gYS9kcml2ZXJzL3BoeS9waHktZ29v
Z2xlLXVzYi5jCisrKyBiL2RyaXZlcnMvcGh5L3BoeS1nb29nbGUtdXNiLmMKQEAgLTU4Nyw2ICs1
ODcsMTkgQEAgc3RhdGljIGludCBnb29nbGVfdXNiX3BoeV9wcm9iZShzdHJ1Y3QgcGxhdGZvcm1f
ZGV2aWNlICpwZGV2KQogCWlmICghZ3BoeS0+aW5zdHMpCiAJCXJldHVybiAtRU5PTUVNOwogCisJ
cmV0ID0gZ29vZ2xlX3VzYl9waHlfcGFyc2VfY2xvY2tzKGdwaHkpOworCWlmIChyZXQpCisJCXJl
dHVybiByZXQ7CisKKwlyZXQgPSBnb29nbGVfdXNiX3BoeV9wYXJzZV9yZXNldHMoZ3BoeSk7CisJ
aWYgKHJldCkKKwkJcmV0dXJuIHJldDsKKworCWd1YXJkKHBtX3J1bnRpbWVfbm9yZXN1bWUpKGRl
dik7CisJcmV0ID0gZGV2bV9wbV9ydW50aW1lX3NldF9hY3RpdmVfZW5hYmxlZChkZXYpOworCWlm
IChyZXQpCisJCXJldHVybiByZXQ7CisKIAlncGh5LT5pbnN0c1tHT09HTEVfVVNCMl9QSFldLnBo
eSA9IGRldm1fcGh5X2NyZWF0ZShkZXYsIE5VTEwsICZnb29nbGVfdXNiMl9waHlfb3BzKTsKIAln
cGh5LT5pbnN0c1tHT09HTEVfVVNCMl9QSFldLmluZGV4ID0gR09PR0xFX1VTQjJfUEhZOwogCWdw
aHktPmluc3RzW0dPT0dMRV9VU0IyX1BIWV0ucGFyZW50ID0gZ3BoeTsKQEAgLTYwMywxNCArNjE2
LDYgQEAgc3RhdGljIGludCBnb29nbGVfdXNiX3BoeV9wcm9iZShzdHJ1Y3QgcGxhdGZvcm1fZGV2
aWNlICpwZGV2KQogCQkJCSAgICAgImZhaWxlZCB0byBjcmVhdGUgdXNiMyBwaHkgaW5zdGFuY2Vc
biIpOwogCXBoeV9zZXRfZHJ2ZGF0YShncGh5LT5pbnN0c1tHT09HTEVfVVNCM19QSFldLnBoeSwg
JmdwaHktPmluc3RzW0dPT0dMRV9VU0IzX1BIWV0pOwogCi0JcmV0ID0gZ29vZ2xlX3VzYl9waHlf
cGFyc2VfY2xvY2tzKGdwaHkpOwotCWlmIChyZXQpCi0JCXJldHVybiByZXQ7Ci0KLQlyZXQgPSBn
b29nbGVfdXNiX3BoeV9wYXJzZV9yZXNldHMoZ3BoeSk7Ci0JaWYgKHJldCkKLQkJcmV0dXJuIHJl
dDsKLQogCXN3X2Rlc2MuZndub2RlID0gZGV2X2Z3bm9kZShkZXYpOwogCXN3X2Rlc2MuZHJ2ZGF0
YSA9IGdwaHk7CiAJc3dfZGVzYy5uYW1lID0gZndub2RlX2dldF9uYW1lKGRldl9md25vZGUoZGV2
KSk7CkBAIC02MzAsMTAgKzYzNSw2IEBAIHN0YXRpYyBpbnQgZ29vZ2xlX3VzYl9waHlfcHJvYmUo
c3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKIAkJcmV0dXJuIGRldl9lcnJfcHJvYmUoZGV2
LCBQVFJfRVJSKHBoeV9wcm92aWRlciksCiAJCQkJICAgICAiZmFpbGVkIHRvIHJlZ2lzdGVyIHBo
eSBwcm92aWRlclxuIik7CiAKLQlyZXQgPSBkZXZtX3BtX3J1bnRpbWVfZW5hYmxlKGRldik7Ci0J
aWYgKHJldCkKLQkJcmV0dXJuIHJldDsKLQogCXJldHVybiAwOwogfQogCgotLSAKMi45OC4wLnJj
Mi4zMDcuZzI0NGI1NmRiYTgtZ29vZwoKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4
LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWls
bWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
