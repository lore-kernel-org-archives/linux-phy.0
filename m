Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B09606A31F
	for <linux-phy@archiver.kernel.org>; Sat,  2 Jan 2027 09:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PZYcSd+z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lrF4hG08
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aDzwR+AjvXLAwvpZnYaKujKGYoYOd3DgrLroE2fYaT0=; b=PZYcSd+zQxxqMMDZ1lC+2S7XzI
	IAQCVNMLxV5L1bC4RQVsOu8LvpYU5weiAXeeW/ZlUI+lb3R+Z2VmBXa42n+EZ81PvB029N+NRevQT
	E3dPn3CC56EAx2VmP10sw8Rjd78Rg/1rG82XxmWat4PbMtPWn7zvdmHGydOs8H2YzgzGRD9YpYc2d
	kc0MvTgI1W2DmH5awKUStmF0yjavwJzqpcO1p8bpIobQJGump0v9G0h6u/HYUMBu11hlD+Tuj66VS
	J2WZuk/n9V1sPj8n2ROPrvbcl4lU6YRi17cQ70UuExfk2dbuZBUDYKb80HZHqp15ks+LBmpnlOqEs
	7BjHA7Bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvo7-00000002Ixe-43Pn;
	Sat, 02 Jan 2027 09:53:52 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvo4-00000002Itp-2Ldt
	for linux-phy@lists.infradead.org;
	Sat, 02 Jan 2027 09:53:50 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so7361887f8f.3
        for <linux-phy@lists.infradead.org>; Sat, 02 Jan 2027 01:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883626; x=1799488426; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PDMFgB5rvrTisfi9phHJbkU/vHvFjYw7NdU/33TYLiI=;
        b=lrF4hG08re7uhrBCi1gMuzKOE/VnV2bvbFDG7v2zzoyEQUXfSM7H/5OmzP/VTAwYh3
         oHJlzDlbHQEX+UYXHdfL3hf8Iqbwy6h0iMW5gyIIpzq5J4x0u5Hg2kiCEbSB31xWGBkO
         MMHFfRhNir57ROrrpJTdv9654E4ahEeCOyr1hmED7ScGxuwzEYXfqvPP8X4Qo++hzOtG
         TdDxYHFE1VcZJDlO5bCUb7gBvV/t87p0rXBrH3Xau+WPk0+9YHg1X6IJIXX1cUr2v9dA
         mTHcofZ6YiU1Mh1vC2xqHK8mP6eGNkadMW3z0mrWE/bnMABdCeWpG6S3nAY1YmFFpUaV
         hXJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883626; x=1799488426;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDMFgB5rvrTisfi9phHJbkU/vHvFjYw7NdU/33TYLiI=;
        b=IY/WDiIW6wubZwipFrsL8Yb7wvOqIS0SAxFEg3USJGBotJdXVU8u8aPhZ8RJjzkgil
         ovZFa6nVgXsOBweOMeb7ySFZy+Fze0s10TjFT4UF05Z2en0CNjL99xYUYStR5jGAeNZR
         LAVyxfLmacSgXcjgIvwIQh3rcYbC93RQF/D+vQBuUt5HbkafUdpuuWOGw6YiBoGVruHN
         AfqjQnIdKTLCo/fDY161sjEYlDSQ/Kb3lP9yveb5Ca8oYbqKCxD5KDA7JaoPmmt1cMhc
         Ls19NVShMH7jCb+7DzVOzOk3KCOHZxQ+3Alx1jHFZaBf2aa7ahJ0h4Zqqs3gN9LR6aba
         IoNw==
X-Forwarded-Encrypted: i=1; AL+hErFEddTyAz8yBQbkOodA7XoanaPXBqTKQ6hPJFHKDVZzWYomMaM4HKWS+XQuNQUTFka7BaQLpxGA9e0=@lists.infradead.org
X-Gm-Message-State: AB4q+uFFOzXfVmknVIpsa3pXyMC/lfTaNjmt74Zs3Ud4cDQQxuf3Lqu4
	WqKtr8xsCjN6HedyBoN/2XgIYe0oZ12TrsQSjSYiFIcYJehltIL8cIDG
X-Gm-Gg: AZFdTZdfXVY8rzyNvMPdf4lUFeyeWTXMuLvsh+iyGZgLEys53Fyd8QZ+eAYurALfgWT
	IGIoBOJwsaf7gwBpvRGm94N/u8TNgiTCWEHHsCSKc6b0nbid8rM+Efh/zoRBSvKceNwUpfgPvFE
	jEV/6Sgus/5e15yzAkWlebfSagYm4a1fkS8WpJhrXSmSyaXjTYGi0p+siCz6EAkIDXc6zyH3fg+
	iViLImeFPVW97Cgu1GyLe5odpiQVQjP70RAAmTE/21WVY48ekQitq83uLt2r0QdXSSWkZ3p59d3
	DHeuxZt+zUzCWeE4JoGYmRqvA5CzJXtfUzVDbQ0P9JYFTFHtBzpG1M6TODorq00vNmncSWCrRfj
	FYyvlsbyLHKU2N66JpDWTfzXUWHiQTpgwBxCtvKxGKbasQZuBRXsY7FQ7AeMigPvUaVfIk3gm4O
	YkJbOrGTgYBXmFZvFMVp4mD2mnVYaygLUth0ypYVWbXKJcvzyD2Rlss0LscYt6UWIXWHppmxhPh
	OCAiN0j+Kosk7sUDZmtlBwwg9tkqLaqpfzRg+23QE9/az5/FTTeEoUvhT4fc3pkHh8zt6lE6kK4
	loTgPbucdxqOs6zawE2Sd0b3W77XPAyxNlke17OPeu8fj0HK6QilZpoxQeSO
X-Received: by 2002:a5d:64c3:0:b0:4ed:8e9c:3788 with SMTP id ffacd0b85a97d-4f00def1e9dmr49530177f8f.53.1798883626520;
        Sat, 02 Jan 2027 01:53:46 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:46 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:32 +0300
Subject: [PATCH v3 6/6] ARM: dts: zte: Declare the HSIC controller node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20270102-zx29usb-v3-6-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
In-Reply-To: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2009;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=0u6DquQPYygrHCGzLJmEk0w/rf3s+ri4YoKfy8dAcP0=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1sflDYJOHPyjifnlH2iAUALLJDZeMTIRVh
 jaM7GA9mSmJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiL4fg//fRRkd7sjInSoc1jLgCj6oEiKLqVzRUW
 i9p78t8ds7v/E0OdiaOWMRNHLgOhGM6/KBjxrSPtKSJca0iG8BNKQlEMeM6Lo1mXMZBpH9Ul3++
 EsI6hXMO/s2iWrItDCEVtgNLIVUzETOuXETysIH2jAcqYCHVcer2Wxvc9E0D+CSRjp0gHQh4h9o
 P3WGIgrEpycZlaoatAZ+qH8tFo+1Fy57QmvwG8lZLp0HHIIjOqHaQcjlUNU49qjwcfm1FVsN3hj
 LyR/UEsqfQAUuEgjDwFyCoZxp+lbs2Y9M/+IyHhmWAnRbXo5CbNBRiAF0UKL7sdolthJozM9nAg
 zoC1QEirOlALZNFLZO4BJkBZj4egdoSB1zdOIqs16JSV3IGjkwdK6Lo8uuDheKURgIEU5NBLQ7+
 9Fz0O6kIp2dFTEaOlhWmNQErgDPIW0ud7E++VpSjs+jtL8KVgcMbI7Zvbo6Zdq+vsSqccQHiY1q
 8c2wmgSvhVGXxqBbDx0ew/oumc+Oa4++d7sJ7IqDN9UgUElcGkRo0LBp4LbxLG7S632y4zthpvI
 cAl21pc++BIMLFr/MlJZlmqXpjEvLecSNm4Jmkh1TUUIxFEjpPt+ZoNYSnVbHGB/ucWw9piaIBp
 9/2OrJdKRcN7EFk4uotBSZMuHv2594CPfCwnjOFdhaUrSuAasYuk=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_015348_658165_52E0864A 
X-CRM114-Status: GOOD (  14.07  )
X-Spam-Score: 1.2 (+)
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhpcyBpcyBmb3IgZG9jdW1lbnRhdGlvbiBwdXJwb3Nlcy4gSSBoYXZlIG5vdCBzZWVuIGFueSBi
b2FyZCB5ZXQgdGhhdAphY3R1YWxseSBjb25uZWN0cyBhbnl0aGluZyB0byBpdC4gT24gbmV3ZXIg
Ym9hcmRzIGl0IHNlZW1zIHRvIGJlIHJlbW92ZWQKZW50aXJlbHkuCgpTaWduZWQtb2ZmLWJ5OiBT
dGVmYW4gRMO2c2luZ2VyIDxzdGVmYW5kb2VzaW5nZXJAZ21haWwuY29tPgoKLS0tCgpWZXJzaW9u
IDM6CiogQWRkIGEgenRlLHp4Mjk3NTIwdjMtdXNiIC5jb21wYXRpYmxlLiBJIGNvdWxkIG1ha2Ug
ZGlmZmVyZW50CmNvbXBhdGlibGVzIGZvciBVU0IgYW5kIEhTSUMsIGJ1dCBJIGhhdmUgbm8gcmVh
c29uIHRvIGJlbGlldmUgdGhhdCB0aGUKY29udHJvbGxlcnMgYXJlIGFueSBkaWZmZXJlbnQuCgoq
IFVwZGF0ZSB0aGUgY29tbWVudCBleHBsYWluaW5nIHRoZSBwb3NzaWJsZSByb2xlIG9mIEhTSUMg
YmFzZWQgb24KZmluZGluZ3MgaW4gWlRFJ3MgVS1Cb290IGR1bXAuIEluIFUtQm9vdCwgdGhlIGNv
ZGUgaXMgY29tbWVudGVkIG91dCwgYnV0Cml0IHJvdWdobHkgbWF0Y2hlcyBiaW5hcnkgY29kZSBp
biB0aGUgQm9vdCBST00uCi0tLQogYXJjaC9hcm0vYm9vdC9kdHMvenRlL3p4Mjk3NTIwdjMuZHRz
aSB8IDIzICsrKysrKysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgMjMgaW5zZXJ0
aW9ucygrKQoKZGlmZiAtLWdpdCBhL2FyY2gvYXJtL2Jvb3QvZHRzL3p0ZS96eDI5NzUyMHYzLmR0
c2kgYi9hcmNoL2FybS9ib290L2R0cy96dGUvengyOTc1MjB2My5kdHNpCmluZGV4IDE2YzZlMGRm
YjA2Mi4uYjdhM2Y5NzhjZWUzIDEwMDY0NAotLS0gYS9hcmNoL2FybS9ib290L2R0cy96dGUvengy
OTc1MjB2My5kdHNpCisrKyBiL2FyY2gvYXJtL2Jvb3QvZHRzL3p0ZS96eDI5NzUyMHYzLmR0c2kK
QEAgLTIwMSw1ICsyMDEsMjggQEAgdXNiOiB1c2JAMTUwMDAwMCB7CiAKIAkJCXN0YXR1cyA9ICJk
aXNhYmxlZCI7CiAJCX07CisKKwkJLyogVGhlIEhTSUMgY29udHJvbGxlciBleGlzdHMgcHJpbWFy
aWx5IG9uIG9sZGVyIGhhcmR3YXJlLiBJIGhhdmVuJ3Qgc2VlbiBhY3R1YWwgdXNlCisJCSAqIG9m
IGl0IG9uIGFueSBib2FyZC4gQ29tbWVudGVkIG91dCBjb2RlIGluIFpURSdzIFUtQm9vdCBkdW1w
IHN1Z2dlc3RzIHRoYXQgaXQgaXMKKwkJICogdXNlZCBpbiBwZXJpcGhlcmFsIG1vZGUgbGlrZSB0
aGUgcmVndWxhciBVU0IgY29udHJvbGxlci4gSS5lLiB0aGUgengyOTc1MjB2MworCQkgKiBib2Fy
ZCBpcyBhIGRhdWdodGVyIGJvYXJkIG9mIGEgbGFyZ2VyIGRldmljZS4KKwkJICoKKwkJICogQm9h
cmRzIG1pZ2h0IGFsc28gdXNlIHRoaXMgaW4gaG9zdCBtb2RlIHRvIHRhbGsgdG8gYSBwZXJpcGhl
cmFsIGNvbm5lY3RlZCB0byBpdC4KKwkJICogU28gZHJfbW9kZSBpc24ndCBzZXQgaGVyZSBvbiBw
dXJwb3NlLgorCQkgKi8KKwkJaHNpYzogdXNiQDE2MDAwMDAgeworCQkJY29tcGF0aWJsZSA9ICJ6
dGUsengyOTc1MjB2My11c2IiLCAic25wcyxkd2MyIjsKKwkJCXJlZyA9IDwweDAxNjAwMDAwIDB4
NDAwMDA+OworCQkJaW50ZXJydXB0cyA9IDxHSUNfU1BJIDQ0IElSUV9UWVBFX0xFVkVMX0hJR0g+
OworCQkJY2xvY2tzID0gPCZ0b3Bjcm0gWlgyOTc1MjBWM19IU0lDX1dDTEs+LCA8JnRvcGNybSBa
WDI5NzUyMFYzX0hTSUNfUENMSz47CisJCQljbG9jay1uYW1lcyA9ICJvdGciLCAidXRtaSI7CisJ
CQlyZXNldHMgPSA8JnRvcGNybSBaWDI5NzUyMFYzX0hTSUNfUkVTRVQ+OworCQkJcmVzZXQtbmFt
ZXMgPSAiZHdjMiI7CisJCQlwb3dlci1kb21haW5zID0gPCZzb2NzeXMgWlgyOTc1MjBWM19QRF9V
U0I+OworCQkJcGh5cyA9IDwmdG9wY3JtIFpYMjk3NTIwVjNfSFNJQ19QSFk+OworCQkJcGh5LW5h
bWVzID0gInVzYjItcGh5IjsKKworCQkJc3RhdHVzID0gImRpc2FibGVkIjsKKwkJfTsKIAl9Owog
fTsKCi0tIAoyLjU2LjEKCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1waHkK
