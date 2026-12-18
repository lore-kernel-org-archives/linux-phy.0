Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E81606A32D
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 10:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aTRBLGlh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XQ3BL4+e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sfMZjGCRR8qbBjrIkfddSMpBL+qVSp5SPyQZL0+4xFg=; b=aTRBLGlhMCUwoBA8qoaOeR4tGq
	OeDZvqkB2mL1ZTZvxcNRTyCJtDHMlHwWPj5P8tGO3thDuZVPZDgIcXuKuVtJBimaYZhXYEeKRopVM
	WZNpUwTnOrx5z7uNr3vMJNo8moQdojMaEClh8ed5I7EV1Kdr+womLqapgya6janup4FvDznJcSXJS
	ydxkTk2AfpQhNvyFL0jSU1bb90O3RK/nzp8M+V2ILKfrTxa0NZLv6RVpSxKz7k5z+8ANTegURnVsA
	aCw/aMPx7Vy+8WFqAXaciELeye8luyuPm52kFhGgE7Y0lyGA+hMjJoTjImaNaUkTpG0KN2kaDU5F9
	3CRFteTw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV5j-0000000217m-3PWk;
	Fri, 18 Dec 2026 10:21:35 +0000
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV5g-0000000216v-3GLq
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 10:21:34 +0000
Received: by mail-ej1-x634.google.com with SMTP id a640c23a62f3a-c598afac7ebso6064466b.1
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 02:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589291; x=1798194091; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2YIrjghQLA/rbVExE03EqLL/pR45XPgromt/ZM/vDVc=;
        b=XQ3BL4+eAFqZVfDKDGOSS46/3YXHZJVv6cx6zPCfbcBZa9spNX7n8/ozUlEjglBrq9
         QEp7Or5oU/bcSBum4sSNN6WloFX8S/FLTVVJ3oKuRJ/Dvrc2WIg8To1xkaolsVxeCuTI
         xXvVVA5b/to2p7n4abEs6N4w7RwCwbfwwchv0fmry+8pZvHUD6mppIwAkwS4gdez/T+p
         UeZLuXrnoG7Z4ufxanrSB9l9RQIYeV0DShikky6KPPGdD+SawEDV68BscbumiZ52hXNG
         IGCx1XQaEaAxw22zdUtKG4690Olba5wUwLsSIsI1+LylWUv1FNxtq3qL8KCAE9biwyfX
         zRwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589291; x=1798194091;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2YIrjghQLA/rbVExE03EqLL/pR45XPgromt/ZM/vDVc=;
        b=vxDeRBBPAonZnaL5dN9fn+agRJl0rUO5fd1LLNES983V6ofl6HMALVvRqQJPaxEsNt
         +0ViMs07Ot2wZYqbxsytHVaxhuzLkUgCeN4f64zOjhPwffyEqJz8jnU6ablbT8c8l9Lp
         ILUrdlIElClxH1OYAxSjmgD8S5W3+AA1ZK8VEFNS9B6X8BLL8gOiajRbDMz4HfmvdyGy
         0wM/3DKa60s+mHX6y1wo/xMTQ/QjiROE2lRqsIBDCE2vD4sBejluzQrAg2oJQNTvZw8T
         YHSAH/MuwqoWm3pazEcu6/MXbopxJyJM/Be9jQhoTdsIqEyW5ujbNygH75jLz80CPg5F
         8G1A==
X-Forwarded-Encrypted: i=1; AL+hErFKuoFd7VcrGCX2ouJGI8/9Ppb9248EIwtjHoOt1msH9vQ+tuAW7PLcBk8w6dbwpjW+cQ1OCwbvO2A=@lists.infradead.org
X-Gm-Message-State: AB4q+uFeterhJ+cHdN39z5isXZ9/czMcWP95dkXgpnle+bV7V5aXgckG
	mRLWcLLSBYoGjCzt5kKlA9wV95f7s3MyP4PBAkelQLHY7xf8edMzenuCSghw/psOsChWjlnnOE7
	L2KSaE9c=
X-Gm-Gg: AZFdTZfa/ORauaw14tqNjIdpHiNsImvPC37E1AaYbdeUgGihUIwzOApA4a8f9qrosRZ
	Fx3tkWx3AeH3KfPV9S92ZFY/YXWUIvizPqNZOUgDhy4YFtoesOZ+UhFd7bq5MumvqQmwRiX469p
	q/5z5e9EWNrPRFr8p6MyfuNvRgHwxyGat+3vhiSfY2lMBjpKsECDr03GVRsDjRx8Gvl2REGObIc
	tn3pPFmMVgBF96KVdO4Q0U9h/7oPzzgKQbi2jqmCOva20FUrlir2xRNYWKDIarLI+hSsFX0Dhmw
	32Rnm2XYz4HOGfOWX8dtfljxBSDA5K6E5K0FM6zPmbtpU1CSFA87Nk/Fke6wk8alkLOLZaaz0q5
	RCBAbVUv41A/4aoPEaxO79+hkjbaDGCXopFaxxotG3kcDJ2j3ql8vA+b75kzATaQbOy9k2g4zyr
	nP5m7Fnl5uD4qdbMy5OlHyM7sPh5bvXHqxGNic4T/dAV0gUI44gpSUHQeUBmmP0Wtl3i4EsTrgN
	1XHEFH8D/Csa4GV2n0m0SfVxMAZNqdF2Xl0qa6xg9cLRA6P4KNX6Pr0TBOq5Sa6TazxPocyXQ97
	w3avxiwHQfeCM7XvLU8ZFQXqLTkZZGnUeSOUPNKpAFe2oWoXvN7zIfl5v2OtBQdrbsTAkg0aYKs
	V+pC7TiJH/cC+5IDY+xFKXxRW0wq7PnfruqHhjiIV
X-Received: by 2002:a17:907:3c8f:b0:c56:77b4:8893 with SMTP id a640c23a62f3a-c56a35c455bmr343525366b.23.1797589290841;
        Fri, 18 Dec 2026 02:21:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb4d93sm252592066b.48.2026.12.18.02.21.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:21:30 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:21:29 +0000
Subject: [PATCH v3] phy: phy-google-usb: reset USB3 PHY before init
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-lga-usbphy-init-v3-1-62e0ba556116@linaro.org>
X-B4-Tracking: v=1; b=H4sIACgJJWsC/3XNwQqDMAyA4VeRntdhoit2p73H2KFqqgGp0royE
 d991csYbOT0B/JlFYE8UxDXbBWeIgceXYrilImmN64jyW1qgTkqANBy6Ix8hnrqF8mOZ2kUllW
 hyFpUIl1Nniy/DvH+SN1zmEe/HA8i7Nv/VgSZpqWSclI1aLgN7Iwfz6PvxI5F/ACY/wAwAagvt
 qp1Y6CgL2DbtjfVkHx18AAAAA==
X-Change-ID: 20261119-lga-usbphy-init-a624836eff26
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_022133_075617_D9D34420 
X-CRM114-Status: GOOD (  17.14  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Z29vZ2xlX3VzYjNfcGh5X2luaXQoKSBhc3N1bWVzIHRoYXQgdGhlIFBIWSBpcyBpbiByZXNldCBh
bmQgdGhhdCB0aGUKVHlwZS1DIEFzc2lzdCAoVENBKSBibG9jayBpcyBpbiBpdHMgcG93ZXItb24g
c3RhdGUuIE5laXRoZXIgaXMgdGhlCmNhc2Ugd2hlbiB0aGUgZHJpdmVyIHByb2JlcyBmb3IgdGhl
IGZpcnN0IHRpbWUgb24gUGl4ZWwgMTAsIHdoZXJlIHRoZQpib290IGxvYWRlciBoYXMgdXNlZCBV
U0IgYmVmb3JlOiB0aGUgUEhZIGlzIG91dCBvZiByZXNldCBhbmQKb3BlcmF0aW9uYWwgKGxhbmUw
IHBoeXN0YXR1cyBpcyBsb3cgcmlnaHQgYXdheSwgd2hlcmVhcyBpdCB0YWtlcyBhYm91dAoxMm1z
IGZvciBhIFBIWSB0aGF0IHJlYWxseSB3YXMgaW4gcmVzZXQpLCBhbmQgdGhlIFRDQSBoYXMgYmVl
bgpzd2l0Y2hlZCB0byBVU0IgYWxyZWFkeSAoVENBX1RDUEMgcmVhZHMgMHgxKS4KCldoZW4gdGhl
IFBIWSBpcyBpbml0aWFsaXNlZCBpbiB0aGF0IHN0YXRlLCB0aGUgc29mdCByZXNldCBvZiB0aGUg
RFdDMwpjb250cm9sbGVyIGhhbmdzIGluIGFib3V0IG9uZSBvdXQgb2YgZm91ciBib290cyBvbiBi
bGF6ZXIgKFBpeGVsIDEwClBybywgMTIgb2YgNTAgYm9vdHMpLCB3aXRoIERDVEwuQ1NGVFJTVCBz
dGlsbCBzZXQgc2Vjb25kcyBsYXRlcjoKCiAgICBkd2MzLWdvb2dsZSBjNDAwMDAwLnVzYjogRFdD
MyBjb250cm9sbGVyIHNvZnQgcmVzZXQgZmFpbGVkLgogICAgZHdjMy1nb29nbGUgYzQwMDAwMC51
c2I6IGVycm9yIC1FVElNRURPVVQ6IGZhaWxlZCB0byBpbml0aWFsaXplIGNvcmUKCkluIGFkZGl0
aW9uLCBnb29nbGVfdXNiM19waHlfcG93ZXJfb24oKSB3YWl0cyBmb3IgdGhlIFRDQSB0byByZXBv
cnQKdGhhdCB0aGUgdHJhbnNpdGlvbiB0byAnbm8gY29ubmVjdGlvbicgaGFzIGNvbXBsZXRlZC4g
VGhlIFRDQSBzdGFydHMKdGhhdCB0cmFuc2l0aW9uIGJ5IGl0c2VsZiBhZnRlciBhIHBvd2VyLW9u
IHJlc2V0IChUQ0FfVENQQyByZXNldHMgdG8gYQpyZXF1ZXN0IGZvciBpdCkuIFdpdGhvdXQgYSBw
b3dlci1vbiByZXNldCB0aGVyZSBpcyBubyBzdWNoIHRyYW5zaXRpb24sCmFuZCB0aGUgd2FpdCBv
bmx5IHN1Y2NlZWRzIGFzIGxvbmcgYXMgdGhlIGV2ZW50IGlzIHN0aWxsIHBlbmRpbmcgZnJvbQpl
YXJsaWVyLiBKdXN0IGFzc2VydGluZyB0aGUgUEhZIHJlc2V0cyBiZWZvcmUgaW5pdGlhbGlzaW5n
IHRoZSBQSFkgaXMKdGhlcmVmb3JlIG5vdCBlbm91Z2g6IHRoZSBldmVudCB3YXMgZ29uZSBpbiA4
IG9mIDMyIGJvb3RzIHRoZW4sIGFuZApwb3dlcmluZyBvbiB0aGUgUEhZIGZhaWxlZCB3aXRoICJQ
b1ItPk5DIHRyYW5zaXRpb24gdGltZW91dCIuCgpTbywgYmVmb3JlIGluaXRpYWxpc2luZyB0aGUg
UEhZOgoqIGFzc2VydCBpdHMgcmVzZXRzIGFuZCBkcm9wIHRoZSByZWZlcmVuY2UgY2xvY2sgcmVx
dWVzdCwgd2hpY2ggaXMgdGhlCiAgc3RhdGUgZ29vZ2xlX3VzYjNfcGh5X2V4aXQoKSBsZWF2ZXMg
dGhlIFBIWSBpbgoqIGNsZWFyIHRoZSBUQ0EncyBldmVudHMgYW5kIHJlcXVlc3QgdGhlIHRyYW5z
aXRpb24gdG8gJ25vCiAgY29ubmVjdGlvbicsIHNvIHRoYXQgZ29vZ2xlX3VzYjNfcGh5X3Bvd2Vy
X29uKCkgd2FpdHMgZm9yIGEKICB0cmFuc2l0aW9uIHRoYXQgdGhpcyBpbml0aWFsaXNhdGlvbiBo
YXMgY2F1c2VkCgpUaGUgcmVzZXRzIGFyZSBrZXB0IGFzc2VydGVkIGZvciAxbXMuIFRoYXQgaXMg
dGhlIGR1cmF0aW9uIHRoYXQgaGFzCmJlZW4gdGVzdGVkLCBub3QgYSBkb2N1bWVudGVkIHJlcXVp
cmVtZW50LgoKV2l0aCB0aGlzLCBVU0IgY2FtZSB1cCBpbiAyMCBvZiAyMCBib290cyBvbiBibGF6
ZXIsIGFuZCBpbiAyNSBvZiAyNQpyZS1wcm9iZXMgb2YgdGhlIGNvbnRyb2xsZXIgKHVuYmluZCBh
bmQgYmluZCBvZiBkd2MzLWdvb2dsZSkuCgpGaXhlczogOGMyYjMzMWU2MzI3ICgicGh5OiBBZGQg
VVNCMyBQSFkgc3VwcG9ydCB0byBHb29nbGUgVGVuc29yIFNvQyBVU0IgUEhZIGRyaXZlciIpCkNj
OiBzdGFibGVAdmdlci5rZXJuZWwub3JnClJldmlld2VkLWJ5OiBQZXRlciBHcmlmZmluIDxwZXRl
ci5ncmlmZmluQGxpbmFyby5vcmc+ClJldmlld2VkLWJ5OiBSRCBCYWJpZXJhIDxyZGJhYmllcmFA
Z29vZ2xlLmNvbT4KVGVzdGVkLWJ5OiBSRCBCYWJpZXJhIDxyZGJhYmllcmFAZ29vZ2xlLmNvbT4K
UmV2aWV3ZWQtYnk6IE1hbml2YW5uYW4gU2FkaGFzaXZhbSA8bWFuaXZhbm5hbi5zYWRoYXNpdmFt
QG9zcy5xdWFsY29tbS5jb20+ClNpZ25lZC1vZmYtYnk6IEFuZHLDqSBEcmFzemlrIDxhbmRyZS5k
cmFzemlrQGxpbmFyby5vcmc+Ci0tLQpDaGFuZ2VzIGluIHYzOgotIGFkZCBDYzogc3RhYmxlQHZn
ZXIua2VybmVsLm9yZyBiZWNhdXNlIGl0IHdpbGwgbGlrZWx5IG1pc3MgdjcuNAotIG5vIGNvZGUg
Y2hhbmdlcwotIExpbmsgdG8gdjI6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvMjAyNjEyMDkt
bGdhLXVzYnBoeS1pbml0LXYyLTEtMjk1ZjhiOWNhMTNlQGxpbmFyby5vcmcKCkNoYW5nZXMgaW4g
djI6Ci0gcmViYXNlIG9udG8gbmV4dC0yMDI2MTIwOAotIGNvbGxlY3QgdGFncwotIExpbmsgdG8g
djE6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3IvMjAyNjExMTktbGdhLXVzYnBoeS1pbml0LXYx
LTEtMWRlNGUwZTZiMTkxQGxpbmFyby5vcmcKLS0tCiBkcml2ZXJzL3BoeS9waHktZ29vZ2xlLXVz
Yi5jIHwgMjAgKysrKysrKysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAyMCBpbnNlcnRp
b25zKCspCgpkaWZmIC0tZ2l0IGEvZHJpdmVycy9waHkvcGh5LWdvb2dsZS11c2IuYyBiL2RyaXZl
cnMvcGh5L3BoeS1nb29nbGUtdXNiLmMKaW5kZXggMmFjZGIyYjBlNTM0Li40ZDcwYjJmMWNmZTMg
MTAwNjQ0Ci0tLSBhL2RyaXZlcnMvcGh5L3BoeS1nb29nbGUtdXNiLmMKKysrIGIvZHJpdmVycy9w
aHkvcGh5LWdvb2dsZS11c2IuYwpAQCAtOCw2ICs4LDcgQEAKICNpbmNsdWRlIDxsaW51eC9iaXRm
aWVsZC5oPgogI2luY2x1ZGUgPGxpbnV4L2NsZWFudXAuaD4KICNpbmNsdWRlIDxsaW51eC9jbGsu
aD4KKyNpbmNsdWRlIDxsaW51eC9kZWxheS5oPgogI2luY2x1ZGUgPGxpbnV4L2lvLmg+CiAjaW5j
bHVkZSA8bGludXgvaW9wb2xsLmg+CiAjaW5jbHVkZSA8bGludXgva2VybmVsLmg+CkBAIC0zNjYs
NiArMzY3LDI1IEBAIHN0YXRpYyBpbnQgZ29vZ2xlX3VzYjNfcGh5X2luaXQoc3RydWN0IHBoeSAq
X3BoeSkKIAkJcmV0dXJuIDA7CiAJfQogCisJLyoKKwkgKiBUaGUgUEhZIG1pZ2h0IGJlIHJ1bm5p
bmcgYWxyZWFkeSwgZS5nLiBiZWNhdXNlIHRoZSBib290IGxvYWRlciBoYXMKKwkgKiB1c2VkIFVT
Qi4gU3RhcnQgZnJvbSB0aGUgc3RhdGUgZ29vZ2xlX3VzYjNfcGh5X2V4aXQoKSBsZWF2ZXMgaXQg
aW4uCisJICovCisJcmV0ID0gcmVzZXRfY29udHJvbF9idWxrX2Fzc2VydChpbnN0LT5udW1fcnN0
cywgaW5zdC0+cnN0cyk7CisJaWYgKHJldCkKKwkJcmV0dXJuIHJldDsKKwlzZXRfcG1ndF9yZWZf
Y2xrX3JlcV9uKGdwaHksIGZhbHNlKTsKKwl1c2xlZXBfcmFuZ2UoMTAwMCwgMjAwMCk7CisKKwkv
KgorCSAqIFJlcXVlc3QgdGhlIHRyYW5zaXRpb24gdG8gJ25vIGNvbm5lY3Rpb24nIHRoZSBUQ0Eg
ZG9lcyBieSBpdHNlbGYKKwkgKiBhZnRlciBhIHBvd2VyLW9uIHJlc2V0LCBhbmQgY2xlYXIgdGhl
IGV2ZW50cyBvZiB3aGF0IGhhcHBlbmVkCisJICogYmVmb3JlOiBnb29nbGVfdXNiM19waHlfcG93
ZXJfb24oKSB3YWl0cyBmb3IgaXQgdG8gY29tcGxldGUuCisJICovCisJcmVnID0gcmVhZGwoZ3Bo
eS0+dXNiM190Y2FfYmFzZSArIFRDQV9JTlRSX1NUU19PRkZTRVQpOworCXdyaXRlbChyZWcsIGdw
aHktPnVzYjNfdGNhX2Jhc2UgKyBUQ0FfSU5UUl9TVFNfT0ZGU0VUKTsKKwl3cml0ZWwoVENBX1RD
UENfVkFMSUQsIGdwaHktPnVzYjNfdGNhX2Jhc2UgKyBUQ0FfVENQQ19PRkZTRVQpOworCiAJcmVn
ID0gcmVhZGwoZ3BoeS0+dXNiM190Y2FfYmFzZSArIFRDQV9DVFJMU1lOQ01PREVfQ0ZHMV9PRkZT
RVQpOwogCXJlZyAmPSB+VENBX0NUUkxTWU5DTU9ERV9DRkcxX1hBX1RJTUVPVVRfVkFMOwogCXJl
ZyB8PSBGSUVMRF9QUkVQKFRDQV9DVFJMU1lOQ01PREVfQ0ZHMV9YQV9USU1FT1VUX1ZBTCwKCi0t
LQpiYXNlLWNvbW1pdDogOTUwNjk1OWJkOGIzMTkyNmUyOWRlOTRlYjRlZGFkZjRmZjJiMTY1Mwpj
aGFuZ2UtaWQ6IDIwMjYxMTE5LWxnYS11c2JwaHktaW5pdC1hNjI0ODM2ZWZmMjYKCkJlc3QgcmVn
YXJkcywKLS0gIApBbmRyw6kgRHJhc3ppayA8YW5kcmUuZHJhc3ppa0BsaW5hcm8ub3JnPgoKCi0t
IApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
