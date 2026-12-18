Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA43606A32E
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 10:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rKFWUn3f;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cCLMAT30
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bgiLepxEPByKWnxd5AXgwVxD0h2MWA2rFM0dK1A8ZTU=; b=rKFWUn3fDrx5d8e3XbpYE99Bo+
	NBa7Z4nyX/n5UFOS2kjQ/nXdC1BMe+ULO23G/B66mC89ZqIlWIYgbN1CnG4aWB4vcY/kQkC0DHXM0
	aZe7xRUpE3o0qIP994ch9s3aqa7vyMM5OhN7xMrQkKQ2lrKg4hjSHXTNvDK4SzlN7PtFeetMhCA3O
	LR+exJAqpUENpMy9M5rR8xHXHUJNIwlljoIEpDujJT8xHuBdV7NRe0ToOh8tY3pM2ACcPJa+kIIr/
	RSQr4O2UpDM3taUr0fFmssEWuI84ic+boF22MEZReIz8rEFxRtvjvmHDSxWyaQN5X4GAJqObPvQfd
	rhYaob3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV3u-000000020e9-0JU3;
	Fri, 18 Dec 2026 10:19:42 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeV3n-000000020aM-3bY8
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 10:19:37 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c530a7692bcso258281266b.2
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 02:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589174; x=1798193974; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0OJnurnxIjrOW6tay4tDNG2g8/W9k7dhdwatukWwSEA=;
        b=cCLMAT308poxB8t8914g4+rXhJgqzv9gRuNzMHXWf4ez6C6fOUMj1KQOsNlbdpgM8Q
         NuOhgpHQ1OcZjDPIGktifOFWRXsMzrKqI/8DYocBPLnujZNilHwFv43h428M6IveKGwR
         wqOhoBrzpfkMUZWWXC8jJOs1Ez1iVp7KfyjymiqTXFaNQg0aKlsz2kAjkMNAcHi2l/MX
         15kfODpDRmOFvlFhN/xQPPBl5dPLzY4/1XjL4lk3l58VGKiyxoK9mmDTP0YHWSU5HDbT
         pYG2JbbG7BHG8YL66zZgW4peiIKhmQ9eo5gfaLZwFw6KQPsF4ncgt4Sb0Xvpo1gQ+PD7
         xZIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589174; x=1798193974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0OJnurnxIjrOW6tay4tDNG2g8/W9k7dhdwatukWwSEA=;
        b=O/MEQqmcBfyRVep6FpZF6hU5tYHfa92ZuxZ64ithZg8Do2OlPb3Qj5GaJfBLDRZQtO
         iSQ93PYMjCWoHrpB4mYuGa2WgtnmaQNLNeATk5ZcolrYHzJ8wkijIoZ+Hs7zAPkIvw7a
         V4oGsVvcuj2/uLdtFITY1lCCuLniH+fr3oanKvJHpyH/26sNliCco4AkV+NMC0YBpkZH
         5SLb4VfXoJNKWs9BanusnPLGU7g91hBtJ9kJE/sPmZHFzD62R/vJ1syG4M35tIMfQFq4
         ywVlnoPq7Y+YaOfM1sb+BJTXI7yOdyijWE7O3lwfqKlVkUWpNk8iUcQAuW7P7PAyTV0a
         UcIA==
X-Forwarded-Encrypted: i=1; AL+hErGIBE+XOIekuUwUgTEArH1Y2d1tgwQQtNmygkTTg9pVtxyCf4PwcDJNY+q7Mtl5TXe9mCIKNZHseP8=@lists.infradead.org
X-Gm-Message-State: AB4q+uHRFFUInxY7dIj6AsVnubi5Ya4rne49IkzA2y98Wv5IdUL0sJNG
	dUqOpeUjArFC0ikYEiOmiGNkAckm6eEKA1MR5U27cYYwiEf+qzCd5ni02lhWtE1h5Gg=
X-Gm-Gg: AZFdTZfQuD0EsR+sn5LrEvzdbnZcSFpFBOxoW3Mt2WRNNH1xcnh+ZjA6nE3QNIG9URe
	me0jaEKQLWrsLrLYlZK3mQR6CGD6uXNlfqYryrwrZFMb4oesxEKm1J+8MxhpNi4pt3nYv2tsMcQ
	+rAN495SaWWYTD9ZCpSHREvxk88m+NyzEH+JKx5StWoNB13lhTeAoWHU+MdK0E28wBlRFU5UMMw
	tafaA/8SeSfReNUb7XElNuoMO433GfvqSPbhIZfvZXN2rJYF7aoWkkYZxiSMVTIMn3rOzrfzUhH
	rOq9xjvxoCQUP/hMMPvq6JsPGQ3EMsUa2eNRAz04Bt0HebfUGMm0Ods88gFphjwK3Ar9A7eCEL5
	RaoMRR55BomYri/4vju9ko9hXVCcVI2d3oG4/yWmmiuF6nnoqD+ADVuTpW9AX7F8Pn0+V/Tx0Em
	lr0zd5nO6jveX3ybDsbBGQcPGqtsM+uZmZAWM80PveZjU9G1GRRr19ENoWfxipRkkanPqmtoS1k
	ZFfVRBqXWNWQIm42Xsz4utYTxZxWEEn1gCJXNAChPHP/nJFxn1C5a/gdLozrSPIQKOUdksuckQ3
	xm577qR8ooVueR/TK3mL6I1BIbV6OLWTm75aIkZ5k0NixaOEBDJuzqhsj0jPrEnvUFCqKdjCJY7
	EvSa8LSJs63iGhIRGCED1GOJbr2ihJQHj0BS0Nn83X+ENgPKnrncQfVEkhOhJ
X-Received: by 2002:a17:907:1c8d:b0:c56:61d6:f8ab with SMTP id a640c23a62f3a-c56a37afcadmr370984766b.43.1797589173954;
        Fri, 18 Dec 2026 02:19:33 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm26258666b.32.2026.12.18.02.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:19:33 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:19:32 +0000
Subject: [PATCH v4 2/2] phy: exynos5-usbdrd: apply gs101 postlock tuning
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-gs101-usb-phy-orientation-v4-2-21a630cee35f@linaro.org>
References: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
In-Reply-To: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 RD Babiera <rdbabiera@google.com>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, phone-devel@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_021935_993290_F03FAA6E 
X-CRM114-Status: UNSURE (   7.54  )
X-CRM114-Notice: Please train this message.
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

UGh5IHR1bmluZ3MgdG8gYmUgYXBwbGllZCBhZnRlciBsb2NrIGFyZSBuZXZlciBhcHBsaWVkIG9u
IGdzMTAxLgoKT24gZ3MxMDEsIGdzMTAxX3R1bmVzX3BpcGUzX3Bvc3Rsb2NrW10gZGlzYWJsZXMg
dGhlIGhpZ2gtc3BlZWQgc3F1ZWxjaApkZXRlY3RvciB3aGVuIGluIFAzIC8gVTMgdG8gc2F2ZSBz
b21lIHBvd2VyLiBJbiBVMyAoVVNCMyBzdXNwZW5kKSB0aGVyZQppcyBubyBTdXBlclNwZWVkIGRh
dGEgdHJhZmZpYyB0byBkZXRlY3QsIGFuZCBsaW5rIHdha2V1cCB1c2VzIExGUFMKdGhyb3VnaCBh
IHNlcGFyYXRlIGxvdy1mcmVxdWVuY3kgZGV0ZWN0b3IuIERpc2FibGluZyB0aGUgaGlnaC1zcGVl
ZCBSWApzcXVlbGNoIGRldGVjdG9yIGluIFUzIGF2b2lkcyBrZWVwaW5nIGl0IHBvd2VyZWQgd2hp
bGUgdGhlIGxpbmsgaXMKc3VzcGVuZGVkLgoKQXBwbHkgUFRTX1BJUEUzX1BPU1RMT0NLIG9uY2Ug
dGhlIFBMTCBhbmQgdGhlIENEUiBoYXZlIGxvY2tlZC4KCkZpeGVzOiAzMjI2N2MyOWJjN2QgKCJw
aHk6IGV4eW5vczUtdXNiZHJkOiBzdXBwb3J0IEV4eW5vcyBVU0JEUkQgMy4xIGNvbWJvIHBoeSAo
SFMgJiBTUykiKQpDYzogc3RhYmxlQHZnZXIua2VybmVsLm9yZwpSZXZpZXdlZC1ieTogUGV0ZXIg
R3JpZmZpbiA8cGV0ZXIuZ3JpZmZpbkBsaW5hcm8ub3JnPgpSZXZpZXdlZC1ieTogTWFuaXZhbm5h
biBTYWRoYXNpdmFtIDxtYW5pdmFubmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbT4KU2ln
bmVkLW9mZi1ieTogQW5kcsOpIERyYXN6aWsgPGFuZHJlLmRyYXN6aWtAbGluYXJvLm9yZz4KLS0t
CiBkcml2ZXJzL3BoeS9zYW1zdW5nL3BoeS1leHlub3M1LXVzYmRyZC5jIHwgMiArKwogMSBmaWxl
IGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2RyaXZlcnMvcGh5L3NhbXN1
bmcvcGh5LWV4eW5vczUtdXNiZHJkLmMgYi9kcml2ZXJzL3BoeS9zYW1zdW5nL3BoeS1leHlub3M1
LXVzYmRyZC5jCmluZGV4IDcxOTAwNTMwYTc4NS4uNzRjNDhhM2QzMzhhIDEwMDY0NAotLS0gYS9k
cml2ZXJzL3BoeS9zYW1zdW5nL3BoeS1leHlub3M1LXVzYmRyZC5jCisrKyBiL2RyaXZlcnMvcGh5
L3NhbXN1bmcvcGh5LWV4eW5vczUtdXNiZHJkLmMKQEAgLTE3NTAsNiArMTc1MCw4IEBAIHN0YXRp
YyBpbnQgZXh5bm9zNV91c2JkcmRfZ3MxMDFfcGlwZTNfaW5pdChzdHJ1Y3QgZXh5bm9zNV91c2Jk
cmRfcGh5ICpwaHlfZHJkKQogCWlmIChyZXQpCiAJCXJldHVybiByZXQ7CiAKKwlleHlub3M1X3Vz
YmRyZF9hcHBseV9waHlfdHVuZXMocGh5X2RyZCwgUFRTX1BJUEUzX1BPU1RMT0NLKTsKKwogCS8q
CiAJICogU2V0IHRoZXNlIHdoaWxlIHN0aWxsIGhvbGRpbmcgcGh5X211dGV4LCBzbyB0aGF0IHRo
ZSBvcmllbnRhdGlvbgogCSAqIHN3aXRjaCBjYWxsYmFjayBjYW4ndCBtaXNzIGFuIG9yaWVudGF0
aW9uIGNoYW5nZS4KCi0tIAoyLjk4LjAucmMxLjI5OS5nMjM3YWM0M2NlMy1nb29nCgoKLS0gCmxp
bnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6
Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
