Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80EB5606A31A
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 20:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dZDcBYx3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=onsGOMno
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jhvx9OqCpRiAUgE9dHUA3dZH8qO+bhvifkzD8XYzT6k=; b=dZDcBYx3rR+OSx9hWAEDnT03ro
	ZuvxJypx/DilydbGi2LN/18U39F8ulYnk06CJszo4S7KmbjHyVg7/ZAz6gPqjk4PdbRNcp22ZjJC7
	0eUBHJ99cAO71otFTkH0NT6zNah6fCYkskrH3d/XrWTMqELdXmtmj9VJZ+pBMXHGlYhBhNm0Zve8a
	S0lu5k5mgTHYxALhOYQwwPmZ4LpASTzZ60MVHxQDlnZDKlVivTM5r95ua1uXyJiZcxajL5mRg0eyC
	ytGFh+v8IIUxULOonWjVg2JCs+NiPqZ/lN6jyDWjYXRZN/ZYsXvv1Gl8f5CXoRppC80M5se4DY1nh
	enZ64jHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6AZ-0000000BRrs-0zBE;
	Tue, 22 Dec 2026 20:09:11 +0000
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6AG-0000000BRgG-14L4
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 20:08:56 +0000
Received: by mail-ej1-x635.google.com with SMTP id a640c23a62f3a-c56c8410f28so248924066b.0
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 12:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970130; x=1798574930; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bWR6P/tP0w4+d9tr+jZY6nV3cX3jdXwSTXKHAzYV4ic=;
        b=onsGOMnoStGYlEIPHkRTBAW6yG99K2mcpJBtVAWQINklOPEBR6fcMsDTUe7L85H+uA
         CJivbLgzOjszrMH+NWhgFvT80Og0cVdmUbvo9GXwp/qkawiEOBG8pKSAeDwfM4aQQQZk
         1m6GlkkXcKC+BHZpz8djd2ZpPRLuQ3wzCJhufU7rZc+ADgYXcAFEsFUsE9EbYC9ERXxI
         AP5ytwJ1tQpInNz1fId7DM3vNyIDnZVOaSFQODRSEDNy3tU8j180dIejdCQ77AGIuYTZ
         6lSzauL7Jctm7pqVYOvMjnG8sRsPFthdALXcYdAwNQ+MU6nmQTfdu+4kWdxBa/aVYzFO
         QQdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970130; x=1798574930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bWR6P/tP0w4+d9tr+jZY6nV3cX3jdXwSTXKHAzYV4ic=;
        b=YRhGk2VSJQLZ3B0FcuigXEFUllZz8kyVoc0j/94bQBLPhg4W5Gi3ABd8bxHWgEZqdo
         Ylap9Wr35GEAPb89glrvK0bgcZnpEh25e5xihBOe5JFNz9MurCYiDqazdorvs29D9iIW
         ia2Etksy5IXf1JgJxKTzrgRkFc0oeEMnDc9YpsiGmHb3AASGmRFRZCh2EFRUPCCiZqDR
         j5Kh0bYGdxC+5lGw+HdN+ATwcOx6gp2C16E+ceqGPUk8uKPcXHzItnyCm5vxM+25pc7J
         cp9gUkgNj3SHsf9J+ittMiY1tjKgBw/Jk0jmIgo25XUAnRdRqynKZmUg+V64byMZleqD
         MpXw==
X-Forwarded-Encrypted: i=1; AL+hErHe9bcIV/Z1YMmbSAdwWcr8hwtTWQZ7p/gbt8LJrnpJWjtuDLU9YJ+zFKLwWgT7nxkQbd2eXmcHP78=@lists.infradead.org
X-Gm-Message-State: AB4q+uFM14MDlueKk7R5CIlw7UayUu371Nqccbow7Azx/QiXoVwfo+vh
	1MbMoLiFdbDS2rxeIG/wQM9jGXZfim71e2B+2154QIPPAp7IPen1H0IyUskwxqqK3MU=
X-Gm-Gg: AZFdTZdfWjgHk2mMrCCZ48sTtqqdLuJUJqMj6tGIUWaCBQvGOdJaqUv4L9VrYJsSESv
	FTBo8+1jz5yR3NkaxhCmGxS+R3in3Iz2ErrWXpTqjEQr0nwc84OZy6n778O84B+yYGrRvYWNwzX
	q9hwjd7SIp0WvyT5qxpf13TVfoglTiThfpxp9Uo9iL78NhJeotl4tvBqyIW2q0nTc3qecW84H2q
	TWdz/klJZrO/Tc/3HL7nLXAyeltn7eaBTWg12ujao3hrY1V/lq07uFb91+xjjqVemWkZhuDUMqA
	Xno+HLrWxQfBVWrRTq54caSQ0irmQw2s67+CVks/B/vlAVHA6gugFIHjzT37V7YEgnh3wqsyUKp
	QZmN+/jzMAK765CA3A/VPO2m+abrYAERV5L5tSIcmSep8ReKHMBkfIEq6/Sbg7pqWAYYIBWL75i
	QMXIq8QPssSuPo0MNJR8vRqwGZCIbPzuTbo3bo0LIIP8PCKlYzPmWSTXkFkubZk8F21/u5JO356
	itnEMauECcjCHNeHGypZbHFmelLHR0FX+cJS0DYx0cUKnUSlsfg58BCzEe/HEKeV3vQqNDuKq4Z
	qTF4MVGvL7c/b5NXJN/+RJNBMD8UbSh8EmlvmTc9hlKUOckZKhpGxrKKm5wdsXLKtjeXg8oyg5b
	lGma934vGV+8lBZz3tv0du4sDmqaFwj1NIryhR/0=
X-Received: by 2002:a17:906:a49d:b0:c59:e7dd:ab08 with SMTP id a640c23a62f3a-c59e7ddabc3mr234052466b.3.1797970130398;
        Tue, 22 Dec 2026 12:08:50 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:49 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 22 Dec 2026 20:08:44 +0000
Subject: [PATCH 2/4] phy: phy-google-usb: fix UAF on probe failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-lga-usbphy-rpm-v1-2-e94f1ea817d5@linaro.org>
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
X-CRM114-CacheID: sfid-20261222_120852_334761_79641496 
X-CRM114-Status: GOOD (  14.29  )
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

QSBmYWlsZWQgZ29vZ2xlX3VzYl9waHlfcHJvYmUoKSBjYW4gbGVhdmUgY29uY3VycmVudGx5IHBy
b2JpbmcgUEhZCmNvbnN1bWVycyBob2xkaW5nIGhhbmRsZXMgdG8gZnJlZWQgZ3BoeSBhbmQgZ3Bo
eS0+aW5zdHMgbWVtb3J5LCBsZWFkaW5nCnRvIGEgdXNlLWFmdGVyLWZyZWUuCgpUaGlzIGlzIGJl
Y2F1c2UgZ29vZ2xlX3VzYl9waHlfcHJvYmUoKSBwdWJsaXNoZXMgdGhlIE9GIFBIWSBwcm92aWRl
cgp2aWEgZGV2bV9vZl9waHlfcHJvdmlkZXJfcmVnaXN0ZXIoKSBiZWZvcmUgY2FsbGluZwp0eXBl
Y19zd2l0Y2hfcmVnaXN0ZXIoKSwgd2hpY2ggY2FuIGZhaWwuIFdpdGhvdXQgZndfZGV2bGluawpz
ZXJpYWxpemF0aW9uIChlLmcuIGZ3X2Rldmxpbms9b2ZmIG9yIGZ3X2Rldmxpbms9cGVybWlzc2l2
ZSksIGEKY29uc3VtZXIgY2FuIGFjcXVpcmUgYSBzdHJ1Y3QgcGh5IGhhbmRsZSBpbiB0aGF0IHdp
bmRvdywgYW5kIG5laXRoZXIKb2ZfcGh5X3Byb3ZpZGVyX3VucmVnaXN0ZXIoKSBub3IgcGh5X2Rl
c3Ryb3koKSB3YWl0cyBmb3IgZXhpc3RpbmcKY29uc3VtZXJzIHRvIHJlbGVhc2UgdGhlaXIgaGFu
ZGxlcyBkdXJpbmcgZGV2cmVzIHJvbGxiYWNrLgoKUmVnaXN0ZXIgdGhlIFR5cGUtQyBvcmllbnRh
dGlvbiBzd2l0Y2ggd2l0aCBhIGRldm0gcmVsZWFzZSBhY3Rpb24gYmVmb3JlCmRldm1fb2ZfcGh5
X3Byb3ZpZGVyX3JlZ2lzdGVyKCksIGFsbG93aW5nIGdvb2dsZV91c2JfcGh5X3JlbW92ZSgpIGFu
ZAp0aGUgc3cgcG9pbnRlciBpbiBzdHJ1Y3QgZ29vZ2xlX3VzYl9waHkgdG8gYmUgcmVtb3ZlZC4K
CkZpeGVzOiBjYmNlNjY2NjljODIgKCJwaHk6IEFkZCBHb29nbGUgVGVuc29yIFNvQyBVU0IgUEhZ
IGRyaXZlciIpCkNjOiBzdGFibGVAdmdlci5rZXJuZWwub3JnClNpZ25lZC1vZmYtYnk6IEFuZHLD
qSBEcmFzemlrIDxhbmRyZS5kcmFzemlrQGxpbmFyby5vcmc+Ci0tLQogZHJpdmVycy9waHkvcGh5
LWdvb2dsZS11c2IuYyB8IDM5ICsrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0tLS0t
LQogMSBmaWxlIGNoYW5nZWQsIDIwIGluc2VydGlvbnMoKyksIDE5IGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvcGh5L3BoeS1nb29nbGUtdXNiLmMgYi9kcml2ZXJzL3BoeS9waHkt
Z29vZ2xlLXVzYi5jCmluZGV4IGI4MjBiMWUzNGFkOS4uMTAyMzgyYTliZDEzIDEwMDY0NAotLS0g
YS9kcml2ZXJzL3BoeS9waHktZ29vZ2xlLXVzYi5jCisrKyBiL2RyaXZlcnMvcGh5L3BoeS1nb29n
bGUtdXNiLmMKQEAgLTE2NSw3ICsxNjUsNiBAQCBzdHJ1Y3QgZ29vZ2xlX3VzYl9waHkgewogCSAq
IGNvbmN1cnJlbnQgYWNjZXNzIHRvIHBoeV9zdGF0ZS4KIAkgKi8KIAlzdHJ1Y3QgbXV0ZXggcGh5
X211dGV4OwotCXN0cnVjdCB0eXBlY19zd2l0Y2hfZGV2ICpzdzsKIAllbnVtIHR5cGVjX29yaWVu
dGF0aW9uIG9yaWVudGF0aW9uOwogCWVudW0gY29tYm9fcGh5X3N0YXRlIHBoeV9zdGF0ZTsKIH07
CkBAIC01MzUsMTEgKzUzNCwxNyBAQCBzdGF0aWMgaW50IGdvb2dsZV91c2JfcGh5X3BhcnNlX3Jl
c2V0cyhzdHJ1Y3QgZ29vZ2xlX3VzYl9waHkgKmdwaHkpCiAJcmV0dXJuIDA7CiB9CiAKK3N0YXRp
YyB2b2lkIGdvb2dsZV91c2JfcGh5X3R5cGVjX3N3aXRjaF91bnJlZ2lzdGVyKHZvaWQgKmRhdGEp
Cit7CisJdHlwZWNfc3dpdGNoX3VucmVnaXN0ZXIoZGF0YSk7Cit9CisKIHN0YXRpYyBpbnQgZ29v
Z2xlX3VzYl9waHlfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKIHsKIAlzdHJ1
Y3QgdHlwZWNfc3dpdGNoX2Rlc2Mgc3dfZGVzYyA9IHsgfTsKIAlzdHJ1Y3QgcGh5X3Byb3ZpZGVy
ICpwaHlfcHJvdmlkZXI7CiAJc3RydWN0IGRldmljZSAqZGV2ID0gJnBkZXYtPmRldjsKKwlzdHJ1
Y3QgdHlwZWNfc3dpdGNoX2RldiAqc3c7CiAJc3RydWN0IGdvb2dsZV91c2JfcGh5ICpncGh5Owog
CXUzMiBhcmdzWzFdOwogCWludCByZXQ7CkBAIC02MDYsNiArNjExLDIwIEBAIHN0YXRpYyBpbnQg
Z29vZ2xlX3VzYl9waHlfcHJvYmUoc3RydWN0IHBsYXRmb3JtX2RldmljZSAqcGRldikKIAlpZiAo
cmV0KQogCQlyZXR1cm4gcmV0OwogCisJc3dfZGVzYy5md25vZGUgPSBkZXZfZndub2RlKGRldik7
CisJc3dfZGVzYy5kcnZkYXRhID0gZ3BoeTsKKwlzd19kZXNjLm5hbWUgPSBmd25vZGVfZ2V0X25h
bWUoZGV2X2Z3bm9kZShkZXYpKTsKKwlzd19kZXNjLnNldCA9IGdvb2dsZV91c2Jfc2V0X29yaWVu
dGF0aW9uOworCisJc3cgPSB0eXBlY19zd2l0Y2hfcmVnaXN0ZXIoZGV2LCAmc3dfZGVzYyk7CisJ
aWYgKElTX0VSUihzdykpCisJCXJldHVybiBkZXZfZXJyX3Byb2JlKGRldiwgUFRSX0VSUihzdyks
CisJCQkJICAgICAiZmFpbGVkIHRvIHJlZ2lzdGVyIHR5cGVjIHN3aXRjaFxuIik7CisKKwlyZXQg
PSBkZXZtX2FkZF9hY3Rpb25fb3JfcmVzZXQoZGV2LCBnb29nbGVfdXNiX3BoeV90eXBlY19zd2l0
Y2hfdW5yZWdpc3Rlciwgc3cpOworCWlmIChyZXQpCisJCXJldHVybiByZXQ7CisKIAlwaHlfcHJv
dmlkZXIgPSBkZXZtX29mX3BoeV9wcm92aWRlcl9yZWdpc3RlcihkZXYsIGdvb2dsZV91c2JfcGh5
X3hsYXRlKTsKIAlpZiAoSVNfRVJSKHBoeV9wcm92aWRlcikpCiAJCXJldHVybiBkZXZfZXJyX3By
b2JlKGRldiwgUFRSX0VSUihwaHlfcHJvdmlkZXIpLApAQCAtNjE1LDI2ICs2MzQsOSBAQCBzdGF0
aWMgaW50IGdvb2dsZV91c2JfcGh5X3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYp
CiAJaWYgKHJldCkKIAkJcmV0dXJuIHJldDsKIAotCXN3X2Rlc2MuZndub2RlID0gZGV2X2Z3bm9k
ZShkZXYpOwotCXN3X2Rlc2MuZHJ2ZGF0YSA9IGdwaHk7Ci0Jc3dfZGVzYy5uYW1lID0gZndub2Rl
X2dldF9uYW1lKGRldl9md25vZGUoZGV2KSk7Ci0Jc3dfZGVzYy5zZXQgPSBnb29nbGVfdXNiX3Nl
dF9vcmllbnRhdGlvbjsKLQotCWdwaHktPnN3ID0gdHlwZWNfc3dpdGNoX3JlZ2lzdGVyKGRldiwg
JnN3X2Rlc2MpOwotCWlmIChJU19FUlIoZ3BoeS0+c3cpKQotCQlyZXR1cm4gZGV2X2Vycl9wcm9i
ZShkZXYsIFBUUl9FUlIoZ3BoeS0+c3cpLAotCQkJCSAgICAgImZhaWxlZCB0byByZWdpc3RlciB0
eXBlYyBzd2l0Y2hcbiIpOwotCiAJcmV0dXJuIDA7CiB9CiAKLXN0YXRpYyB2b2lkIGdvb2dsZV91
c2JfcGh5X3JlbW92ZShzdHJ1Y3QgcGxhdGZvcm1fZGV2aWNlICpwZGV2KQotewotCXN0cnVjdCBn
b29nbGVfdXNiX3BoeSAqZ3BoeSA9IGRldl9nZXRfZHJ2ZGF0YSgmcGRldi0+ZGV2KTsKLQotCXR5
cGVjX3N3aXRjaF91bnJlZ2lzdGVyKGdwaHktPnN3KTsKLX0KLQogc3RhdGljIGNvbnN0IHN0cnVj
dCBvZl9kZXZpY2VfaWQgZ29vZ2xlX3VzYl9waHlfb2ZfbWF0Y2hbXSA9IHsKIAl7CiAJCS5jb21w
YXRpYmxlID0gImdvb2dsZSxsZ2EtdXNiLXBoeSIsCkBAIC02NDUsNyArNjQ3LDYgQEAgTU9EVUxF
X0RFVklDRV9UQUJMRShvZiwgZ29vZ2xlX3VzYl9waHlfb2ZfbWF0Y2gpOwogCiBzdGF0aWMgc3Ry
dWN0IHBsYXRmb3JtX2RyaXZlciBnb29nbGVfdXNiX3BoeSA9IHsKIAkucHJvYmUJPSBnb29nbGVf
dXNiX3BoeV9wcm9iZSwKLQkucmVtb3ZlID0gZ29vZ2xlX3VzYl9waHlfcmVtb3ZlLAogCS5kcml2
ZXIgPSB7CiAJCS5uYW1lCQk9ICJnb29nbGUtdXNiLXBoeSIsCiAJCS5vZl9tYXRjaF90YWJsZQk9
IGdvb2dsZV91c2JfcGh5X29mX21hdGNoLAoKLS0gCjIuOTguMC5yYzIuMzA3LmcyNDRiNTZkYmE4
LWdvb2cKCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFk
ZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51
eC1waHkK
