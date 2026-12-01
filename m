Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69952606A31A
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 23:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fJjVXYg1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Jv4NMO5n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cVHM6gDQrbhSM8o0DhnBK/BnNPhAyJWGDVqP7DwDplI=; b=fJjVXYg1D7wLvyo5VTLdjeT0Ls
	G5s08/z60J8pya+7homUm0Qw8je53RvWEh9cCLWUyvPizAUlDow/ibVcyYGUkCtaOavJJHx6dvfd0
	qDNgN6lV7kklSGSoRlUi3HVIptZa00qeVbIP8cwTOb73CXsEhlKXHN0Y0itlgVH7Be02936ma7lzk
	Q9eW1np91+nGz8yZ7s5OCmK8/oTwbj94C7bObwHw4tjKW6c+Iww7rwp9J3JebG7Oa0aOX1tID8+2/
	UbRB4UgaxY2LsHReh1eyxLy4c2OEQejg5vUFpTPU1tnQe44he+iAx6Qyxor6CP0iG9JLg/9cvsYyY
	kB+ENxwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXMO-00000009fo9-0W0Z;
	Tue, 01 Dec 2026 23:34:08 +0000
Received: from mail-oi1-x234.google.com ([2607:f8b0:4864:20::234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYXMJ-00000009fn4-0OHV
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 23:34:06 +0000
Received: by mail-oi1-x234.google.com with SMTP id 5614622812f47-4b28d7c729fso9452006b6e.0
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 15:34:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796168041; cv=none;
        d=google.com; s=arc-20260327;
        b=DQIGi6MxwbIlEL3d8keUVThS4PdWfSPIg0OsMr/NFbygPu3SfOCYVhQrYYjYowSw9r
         X419hy6MNFinsfVqZk71UMKFFeS+543svOqq8BORDUJuGQCfnJBcZWwydgRgEcMZ3N5f
         hRZTRg9iW5kO5XvTBbAQYtw3fNG4exGucBSRjA9VDnAbdzmvnqdvXTKFtnr1K8df5+vJ
         b4QLWdyxIsTCnuQYT5rtgtlxP7zbcL5tmC+V/fr4Zh5dHmca9oEHPYfxJu6PBNGQGzaZ
         cisXP78u9nPHKp2BMc9G9Mp8f0ijzmaZOwQRhgl/RszDd/4IFYGiYFf6SI5kvhipfapw
         ucDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6hrPZZBxl/YVciIXNF/KPkD6gFAfm+weOZalND6IwBU=;
        fh=66pb9/oRXNABxhw/W4xSlPsu16890a1nQIfrCv0V8Io=;
        b=dE0Znz3wPU0qcX9oIYY/p49FnpUc1q8mn3nIgUJUG/SfweKRNn3RVfvYDPGDKluWNa
         tCkzkAx5u/slLbrIhAjbigHGfB9TcCrHXl+EqqDew/3qEx2npzCJX1WkH8lHsZw48S/m
         EXqf3YSwAI4RRKSV5jBPh81E8Jy3JAFbQKI3Jfpmi1sETdNQFYJVvrNseAh2emOTVoMW
         sbqM/O4cyFxUig/VV2RtZkXO0xVhTANEhNjlEm6EhnawdRhV3HDFYV15d5Yx7jyhhSUn
         35oYSFDdxhoDIlAOwxFZ2mitgRc37JwORS1dTkFJYHdbvI7mexC2H8tpcQK4AUOX34Oy
         0RBQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796168041; x=1796772841; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6hrPZZBxl/YVciIXNF/KPkD6gFAfm+weOZalND6IwBU=;
        b=Jv4NMO5njJRx4nepSG0j1v0IVfTZhctEjygfC+llbKdHVLCMKIFTgCE2A6IRPN8Pbm
         RhBr9GZ78AGobBdL456vDsrtogfBvXTXIpmnavZSPYWMvPyfTxzXBgQ3LeJfBn/vicxf
         Bc/awJ61mQI6g3Zjji5ooYRYfg+GUoGWCNwXxA8cYb1fpS3LE5yMNA0Enp6fEPk791VJ
         eVqh8Kyfpj0zTujgzHhC6jYLSinqFRKOOH9dZ57lDo0UVlUiYyfl5awG2zYGDM474T7e
         dAmzg1kUD9IatiKV97yf9Vf1bBsMgUI+s6cBgIE64XW11QXkUqnlWj1B6uuR1SmFG18N
         ZlIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796168041; x=1796772841;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6hrPZZBxl/YVciIXNF/KPkD6gFAfm+weOZalND6IwBU=;
        b=JDs52J7mQnAwEDE0ATXvvxNf/tDMv0qhpFC+o4tkhcvqmInQYGO1jcyKrSgcUv5CAB
         BgDTx9IcTHGgqcf/pIBR/NbsGHC7uxT4sj20uHNdJ4zqXfMzvRupCR9xKumhTWL/dm/Y
         Le3YTtirNrUVVMzPx0er0yscNr5rf6QRCsLsJGK7LLg9htT+NArSf01kEKt1So+8ODkS
         HCYhYIECRyB1ks28ICoRtnvDeMJkd5L315O+oQOZd6WxxTumYIKCj0vSSEnFvbmPbLdK
         QiRsJGg4fWH0EukjFtOiN/rvGVIxfeiBI1JRSw8pouU1LJkS+TQDLMeFeOEbKjQlzwpW
         LzFg==
X-Forwarded-Encrypted: i=1; AL+hErGMGxOuAHFxVQgHXN5WLKMA7WkcBIIkWZe9Icz77ftcyV8S8PLs8xS3UjHKzlxlyXglYMuv5g4FIko=@lists.infradead.org
X-Gm-Message-State: APuU4Z9dKsZvud4AsQp5682D9sMWwj9BPW0D72HVQvC1FfLdW4wonJae
	r41IAeMmswJNoF7A2IY7Cm9TVS4K7EV2gEuybic3zvAa9njHYQHhq/IeCNKxa9iRknTKijlNAZN
	ekK/ZfVCK2UILHdEXcWbrOd56KoxuOpI9kGiD+twO
X-Gm-Gg: AZFdTZc3qkjfbDpyo+l3ArFymej8vCcCgearf3Db4GQFJ4YRMbOkR8VeI9OT+Zym/DT
	XXezELoILnKxpGU7oVJBrVkWCXGJILEdo6X+3Vg0g0yxWuvK9oJOwfs8xWhjcQ/xZhDbZMqNBcJ
	zs0elpA3TglVmMinkxYSLVQSL/aaJBYVmrtYbHEpRMjtMYU7D3LXRVqeQM64Qr79juVvdWK8bWm
	c0DrUy49yNoHpTkOaQVzfr+whZwk4oHGX2Y+RfcTH4a6tjtGhAlYp1xz9O5QAUYP4i+suXeYp7Y
	IVyADYD/KTGTrKWLAEp4TBOC/PfywSHf1NqhlMcYEuXtF1vHugaKjqD0/EZp55YQMZKP+wQgP1c
	H/ea2UV6N+0xnVyoG/t/FLeBKOCJ4QQ0nZJQ/0sxGzeri7lWPLWtSWkezorE4wsf1sCg=
X-Received: by 2002:a05:6808:23ca:b0:4b5:5bfd:518f with SMTP id
 5614622812f47-57a08917887mr46974403b6e.21.1796168040508; Tue, 01 Dec 2026
 15:34:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261119-lga-usbphy-init-v1-1-1de4e0e6b191@linaro.org>
In-Reply-To: <20261119-lga-usbphy-init-v1-1-1de4e0e6b191@linaro.org>
From: RD Babiera <rdbabiera@google.com>
Date: Tue, 1 Dec 2026 15:33:49 -0800
X-Gm-Features: Aa3M54phvAhw7Hz9EPNNPnAG8f_2vQUdjbx-tIDsNoMUu7biJ3JOVsh2pA-OSvY
Message-ID: <CALzBnUFxSotjhZSFc2y===DuvAusxiq_Ft6dSNW6rzmbbD5pQg@mail.gmail.com>
Subject: Re: [PATCH] phy: phy-google-usb: reset USB3 PHY before init
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Neill Kapron <nkapron@google.com>, Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-phy@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_153403_154429_4C645CD2 
X-CRM114-Status: GOOD (  25.25  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgQW5kcsOpLAoKVGhhbmtzIGZvciB0YWtpbmcgdGhlIHRpbWUgdG8gdHJhY2sgYW5kIHRlc3Qg
dGhpcyBpc3N1ZS4KCkFkZGluZyBteSBvYnNlcnZhdGlvbnMgYmVsb3c6CgpPbiBUaHUsIE5vdiAx
OSwgMjAyNiBhdCAyOjQ34oCvQU0gQW5kcsOpIERyYXN6aWsgPGFuZHJlLmRyYXN6aWtAbGluYXJv
Lm9yZz4gd3JvdGU6Cj4KPiBnb29nbGVfdXNiM19waHlfaW5pdCgpIGFzc3VtZXMgdGhhdCB0aGUg
UEhZIGlzIGluIHJlc2V0IGFuZCB0aGF0IHRoZQo+IFR5cGUtQyBBc3Npc3QgKFRDQSkgYmxvY2sg
aXMgaW4gaXRzIHBvd2VyLW9uIHN0YXRlLiBOZWl0aGVyIGlzIHRoZQo+IGNhc2Ugd2hlbiB0aGUg
ZHJpdmVyIHByb2JlcyBmb3IgdGhlIGZpcnN0IHRpbWUgb24gUGl4ZWwgMTAsIHdoZXJlIHRoZQo+
IGJvb3QgbG9hZGVyIGhhcyB1c2VkIFVTQiBiZWZvcmU6IHRoZSBQSFkgaXMgb3V0IG9mIHJlc2V0
IGFuZAo+IG9wZXJhdGlvbmFsIChsYW5lMCBwaHlzdGF0dXMgaXMgbG93IHJpZ2h0IGF3YXksIHdo
ZXJlYXMgaXQgdGFrZXMgYWJvdXQKPiAxMm1zIGZvciBhIFBIWSB0aGF0IHJlYWxseSB3YXMgaW4g
cmVzZXQpLCBhbmQgdGhlIFRDQSBoYXMgYmVlbgo+IHN3aXRjaGVkIHRvIFVTQiBhbHJlYWR5IChU
Q0FfVENQQyByZWFkcyAweDEpLgo+Cj4gV2hlbiB0aGUgUEhZIGlzIGluaXRpYWxpc2VkIGluIHRo
YXQgc3RhdGUsIHRoZSBzb2Z0IHJlc2V0IG9mIHRoZSBEV0MzCj4gY29udHJvbGxlciBoYW5ncyBp
biBhYm91dCBvbmUgb3V0IG9mIGZvdXIgYm9vdHMgb24gYmxhemVyIChQaXhlbCAxMAo+IFBybywg
MTIgb2YgNTAgYm9vdHMpLCB3aXRoIERDVEwuQ1NGVFJTVCBzdGlsbCBzZXQgc2Vjb25kcyBsYXRl
cjoKPgo+ICAgICBkd2MzLWdvb2dsZSBjNDAwMDAwLnVzYjogRFdDMyBjb250cm9sbGVyIHNvZnQg
cmVzZXQgZmFpbGVkLgo+ICAgICBkd2MzLWdvb2dsZSBjNDAwMDAwLnVzYjogZXJyb3IgLUVUSU1F
RE9VVDogZmFpbGVkIHRvIGluaXRpYWxpemUgY29yZQo+Cj4gSW4gYWRkaXRpb24sIGdvb2dsZV91
c2IzX3BoeV9wb3dlcl9vbigpIHdhaXRzIGZvciB0aGUgVENBIHRvIHJlcG9ydAo+IHRoYXQgdGhl
IHRyYW5zaXRpb24gdG8gJ25vIGNvbm5lY3Rpb24nIGhhcyBjb21wbGV0ZWQuIFRoZSBUQ0Egc3Rh
cnRzCj4gdGhhdCB0cmFuc2l0aW9uIGJ5IGl0c2VsZiBhZnRlciBhIHBvd2VyLW9uIHJlc2V0IChU
Q0FfVENQQyByZXNldHMgdG8gYQo+IHJlcXVlc3QgZm9yIGl0KS4gV2l0aG91dCBhIHBvd2VyLW9u
IHJlc2V0IHRoZXJlIGlzIG5vIHN1Y2ggdHJhbnNpdGlvbiwKPiBhbmQgdGhlIHdhaXQgb25seSBz
dWNjZWVkcyBhcyBsb25nIGFzIHRoZSBldmVudCBpcyBzdGlsbCBwZW5kaW5nIGZyb20KPiBlYXJs
aWVyLiBKdXN0IGFzc2VydGluZyB0aGUgUEhZIHJlc2V0cyBiZWZvcmUgaW5pdGlhbGlzaW5nIHRo
ZSBQSFkgaXMKPiB0aGVyZWZvcmUgbm90IGVub3VnaDogdGhlIGV2ZW50IHdhcyBnb25lIGluIDgg
b2YgMzIgYm9vdHMgdGhlbiwgYW5kCj4gcG93ZXJpbmcgb24gdGhlIFBIWSBmYWlsZWQgd2l0aCAi
UG9SLT5OQyB0cmFuc2l0aW9uIHRpbWVvdXQiLgo+Cj4gU28sIGJlZm9yZSBpbml0aWFsaXNpbmcg
dGhlIFBIWToKPiAqIGFzc2VydCBpdHMgcmVzZXRzIGFuZCBkcm9wIHRoZSByZWZlcmVuY2UgY2xv
Y2sgcmVxdWVzdCwgd2hpY2ggaXMgdGhlCj4gICBzdGF0ZSBnb29nbGVfdXNiM19waHlfZXhpdCgp
IGxlYXZlcyB0aGUgUEhZIGluCj4gKiBjbGVhciB0aGUgVENBJ3MgZXZlbnRzIGFuZCByZXF1ZXN0
IHRoZSB0cmFuc2l0aW9uIHRvICdubwo+ICAgY29ubmVjdGlvbicsIHNvIHRoYXQgZ29vZ2xlX3Vz
YjNfcGh5X3Bvd2VyX29uKCkgd2FpdHMgZm9yIGEKPiAgIHRyYW5zaXRpb24gdGhhdCB0aGlzIGlu
aXRpYWxpc2F0aW9uIGhhcyBjYXVzZWQKPgo+IFRoZSByZXNldHMgYXJlIGtlcHQgYXNzZXJ0ZWQg
Zm9yIDFtcy4gVGhhdCBpcyB0aGUgZHVyYXRpb24gdGhhdCBoYXMKPiBiZWVuIHRlc3RlZCwgbm90
IGEgZG9jdW1lbnRlZCByZXF1aXJlbWVudC4KPgo+IFdpdGggdGhpcywgVVNCIGNhbWUgdXAgaW4g
MjAgb2YgMjAgYm9vdHMgb24gYmxhemVyLCBhbmQgaW4gMjUgb2YgMjUKPiByZS1wcm9iZXMgb2Yg
dGhlIGNvbnRyb2xsZXIgKHVuYmluZCBhbmQgYmluZCBvZiBkd2MzLWdvb2dsZSkuCj4KPiBGaXhl
czogOGMyYjMzMWU2MzI3ICgicGh5OiBBZGQgVVNCMyBQSFkgc3VwcG9ydCB0byBHb29nbGUgVGVu
c29yIFNvQyBVU0IgUEhZIGRyaXZlciIpCj4gU2lnbmVkLW9mZi1ieTogQW5kcsOpIERyYXN6aWsg
PGFuZHJlLmRyYXN6aWtAbGluYXJvLm9yZz4KClJldmlld2VkLWJ5OiBSRCBCYWJpZXJhIDxyZGJh
YmllcmFAZ29vZ2xlLmNvbT4KVGVzdGVkLWJ5OiBSRCBCYWJpZXJhIDxyZGJhYmllcmFAZ29vZ2xl
LmNvbT4KCj4gKwo+ICsgICAgICAgLyoKPiArICAgICAgICAqIFJlcXVlc3QgdGhlIHRyYW5zaXRp
b24gdG8gJ25vIGNvbm5lY3Rpb24nIHRoZSBUQ0EgZG9lcyBieSBpdHNlbGYKPiArICAgICAgICAq
IGFmdGVyIGEgcG93ZXItb24gcmVzZXQsIGFuZCBjbGVhciB0aGUgZXZlbnRzIG9mIHdoYXQgaGFw
cGVuZWQKPiArICAgICAgICAqIGJlZm9yZTogZ29vZ2xlX3VzYjNfcGh5X3Bvd2VyX29uKCkgd2Fp
dHMgZm9yIGl0IHRvIGNvbXBsZXRlLgo+ICsgICAgICAgICovCj4gKyAgICAgICByZWcgPSByZWFk
bChncGh5LT51c2IzX3RjYV9iYXNlICsgVENBX0lOVFJfU1RTX09GRlNFVCk7Cj4gKyAgICAgICB3
cml0ZWwocmVnLCBncGh5LT51c2IzX3RjYV9iYXNlICsgVENBX0lOVFJfU1RTX09GRlNFVCk7Cj4g
KyAgICAgICB3cml0ZWwoVENBX1RDUENfVkFMSUQsIGdwaHktPnVzYjNfdGNhX2Jhc2UgKyBUQ0Ff
VENQQ19PRkZTRVQpOwoKVGhlcmUgaXMgYSB3b3JrYXJvdW5kIGZvciB3YXJtIGJvb3Qgd2hlcmUg
aWYgVENBX1RDUEMgaXMgbm90Cml0cyByZXNldCB2YWx1ZSAoVENBX1RDUENfVkFMSUQpLCB0aGVu
IGl0IHdvdWxkIGJlIGZpbmUgdG8gc2tpcAp0aGUgZmlyc3Qgd2FpdF90Y2FfeGFfYWNrIGluIGdv
b2dsZV91c2IzX3BoeV9wb3dlcl9vbi4KCkJ1dCwgc2luY2UgdGhlIHJlZ2lzdGVyIHZhbHVlIGlz
bid0IHByb3BhZ2F0ZWQgdW50aWwgcmVzZXQgaXMgbGlmdGVkLAp0aGUgREJHXyByZWdpc3RlcnMg
aW4gdXNiM190Y2FfYmFzZSBhcmUgaWRlbnRpY2FsIHRvIGNvbGQgYm9vdApkdXJpbmcgcGh5X2lu
aXQoKSBhbmQgcGh5X3Bvd2VyX29uKCkgd2l0aCB0aGlzIGNoYW5nZS4KCkkgdGVzdGVkIHRoaXMg
b24geW91ciBzYW1lIHRlc3QgY2FzZXPigJR2YWxpZGF0aW5nIGJvb3Rsb2FkZXIgaW50bwpmYXN0
Ym9vdCBhcyB3ZWxsIGFzIHVuYmluZGluZyBhbmQgcmViaW5kaW5nIGR3YzMtZ29vZ2xlIHdpdGgg
dGhlCnBvd2VyIGRvbWFpbiBoZWxkIG9uLCBhbmQgc3VwZXJzcGVlZCBlbnVtZXJhdGlvbiByZWNv
dmVyZWQgaW4KYWxsIGNhc2VzLgoKPiAgICAgICAgIHJlZyA9IHJlYWRsKGdwaHktPnVzYjNfdGNh
X2Jhc2UgKyBUQ0FfQ1RSTFNZTkNNT0RFX0NGRzFfT0ZGU0VUKTsKPiAgICAgICAgIHJlZyAmPSB+
VENBX0NUUkxTWU5DTU9ERV9DRkcxX1hBX1RJTUVPVVRfVkFMOwo+ICAgICAgICAgcmVnIHw9IEZJ
RUxEX1BSRVAoVENBX0NUUkxTWU5DTU9ERV9DRkcxX1hBX1RJTUVPVVRfVkFMLAo+Cj4gLS0tCj4g
YmFzZS1jb21taXQ6IDc0OWE0ZGUzNzA0MDk0NjRjZjg1MDFlYzViMjQ1MWRmNDVjODRlYjQKPiBj
aGFuZ2UtaWQ6IDIwMjYxMTE5LWxnYS11c2JwaHktaW5pdC1hNjI0ODM2ZWZmMjYKPgo+IEJlc3Qg
cmVnYXJkcywKPiAtLQo+IEFuZHLDqSBEcmFzemlrIDxhbmRyZS5kcmFzemlrQGxpbmFyby5vcmc+
Cj4KCkJlc3QsClJECgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMu
aW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1waHkK
