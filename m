Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A272606A683
	for <linux-phy@archiver.kernel.org>; Sat,  2 Jan 2027 10:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qTaYTZNo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FXOuE6v9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZQ5mmvVBUfRakGi6fYamVYmSIkFsX2i+49KRmltg/EQ=; b=qTaYTZNoeOPdG+EnYPp5lpaMAW
	AjE+8geeUVDAbRdWb/pPHCbxfTOMCKks7fvMHNklmHgD6uC5dbEoeP4jOQKT2KhVWCZK9EA8sX/Y5
	5izgLdnG9mSBMjKCro39NKFVirzgDIgrKf/IRUtEfRODS1TdtDlWk0+fV8n4vFPk8PTVhZh48/UPO
	cJKvB3IHZ89h6B8YAYRkRHC726ILbgc0sowKUwxnIZITRC8Q0nCGXautzcC15EEr2/crqH1XmmqtI
	7wS3SGZX/up/yRMLhVW+5bjBBIEXNbb77UXeXLg2ciOShPXaeWb0Dt4Jh8Zv+/0VOPT+/detX133K
	DZ15bMZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvyc-00000002Kvl-34vu;
	Sat, 02 Jan 2027 10:04:42 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvyb-00000002Kvf-00Qx
	for linux-phy@lists.infradead.org;
	Sat, 02 Jan 2027 10:04:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6EDF0601D5;
	Sat,  2 Jan 2027 10:04:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A98A41F000C4;
	Sat,  2 Jan 2027 10:04:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798884280;
	bh=aO4mbPByHss2kZp5/ulsmp8+LLGs24M6fTaKx/sdos4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FXOuE6v9sJQeN5g3xfykiUzZTKE09qngtK5Fs/jkkAqomC27PDIexURJ2uYiVHkrj
	 1kPdTBH5wWOFbhjwkgFyUaJxNXcnQEHiLwZpH7xA2ZKEU2lOhNE0RFv3Ax/j3SIum3
	 zVIYmRHtdZdSvfJcKhAsZxOgzBgE0nHz6w46T2qxHLcNoMWn6YNACyloSsaI0MHZvn
	 mUH00UmBjr2hyrxzISEduldlRJp03NHGjNnZg2hPtTPBMQ7Yf9a5KNwqQ1fySW45JN
	 3nF22fjQ9n3hRklw0mekVWqyE59nSdp8qqshuYiN5w9opjk+T6qOS7YeP0ueREcjn9
	 tj1QZlmqBny3Q==
Message-ID: <sashiko-outbox-295299@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/6] ARM: dts: zte: Declare the HSIC controller node
To: =?utf-8?b?U3RlZmFuIETDtnNpbmdlcg==?= <stefandoesinger@gmail.com>
Cc: devicetree@vger.kernel.org, mfd@lists.linux.dev, linux-phy@lists.infradead.org, linux-usb@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20270102-zx29usb-v3-6-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
 <20270102-zx29usb-v3-6-2faf7ef5fd8f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 02 Jan 2027 10:04:39 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIEFSTTogZHRzOiB6dGU6
IHN3YXBwZWQgb3RnIGFuZCB1dG1pIGNsb2NrcyBpbiBoc2ljIG5vZGUKLSBbTWVkaXVtXSBBUk06
IGR0czogenRlOiBzd2FwcGVkIG90ZyBhbmQgdXRtaSBjbG9ja3MgaW4gdXNiIG5vZGUKLS0KCmNv
bW1pdCBjM2RhYTc4MDgxYzM0NDY4NzZlNjU3MDliOTU2MTRiZjBkZWE0NzE1CkF1dGhvcjogU3Rl
ZmFuIETDtnNpbmdlciA8c3RlZmFuZG9lc2luZ2VyQGdtYWlsLmNvbT4KCkFSTTogZHRzOiB6dGU6
IERlY2xhcmUgdGhlIEhTSUMgY29udHJvbGxlciBub2RlCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBk
aXNhYmxlZCBoc2ljICh1c2JAMTYwMDAwMCkgZHdjMiBjb250cm9sbGVyIG5vZGUgdG8KengyOTc1
MjB2My5kdHNpLgoKPiBkaWZmIC0tZ2l0IGEvYXJjaC9hcm0vYm9vdC9kdHMvenRlL3p4Mjk3NTIw
djMuZHRzaSBiL2FyY2gvYXJtL2Jvb3QvZHRzL3p0ZS96eDI5NzUyMHYzLmR0c2kKPiBpbmRleCAx
NmM2ZTBkZmIwNjIzLi5iN2EzZjk3OGNlZTM4IDEwMDY0NAo+IC0tLSBhL2FyY2gvYXJtL2Jvb3Qv
ZHRzL3p0ZS96eDI5NzUyMHYzLmR0c2kKPiArKysgYi9hcmNoL2FybS9ib290L2R0cy96dGUvengy
OTc1MjB2My5kdHNpCj4gQEAgLTIwMSw1ICsyMDEsMjggQEAgdXNiOiB1c2JAMTUwMDAwMCB7Cj4g
IAo+ICAJCQlzdGF0dXMgPSAiZGlzYWJsZWQiOwo+ICAJCX07CgpbU2V2ZXJpdHk6IE1lZGl1bV0K
QXJlIHRoZSAib3RnIiBhbmQgInV0bWkiIGNsb2NrcyBzd2FwcGVkIGluIHVzYkAxNTAwMDAwLCBh
ZGRlZCBlYXJsaWVyIGluCnRoaXMgc2VyaWVzIGluIGNvbW1pdCAiQVJNOiBkdHM6IHp0ZTogRGVj
bGFyZSBub2RlcyB0byBlbmFibGUgdGhlIGJvYXJkJ3MKZHdjMiBjb250cm9sbGVyIj8KCkluIGRy
aXZlcnMvY2xrL3p0ZS9jbGstengyOTc1MjB2My5jLCBaWDI5NzUyMFYzX1VTQl9QQ0xLIGlzIHRo
ZSBBSEIgYnVzCmludGVyZmFjZSBjbG9jayBhbmQgWlgyOTc1MjBWM19VU0JfV0NMSyBpcyB0aGUg
MjQgTUh6IE1QTEwtZGVyaXZlZCBjbG9jaywKd2hlcmVhcyBkd2MyIGV4cGVjdHMgIm90ZyIgdG8g
YmUgdGhlIGJ1cyBjbG9jayAoaHNvdGctPmNsaykgYW5kICJ1dG1pIiB0bwpiZSB0aGUgb3B0aW9u
YWwgUEhZL1VUTUkgY2xvY2suCgpJZiBhIGJvYXJkIGVuYWJsZXMgdXNiLXJvbGUtc3dpdGNoIG9u
IHVzYkAxNTAwMDAwLCBkd2MyX2RyZF9yb2xlX3N3X3NldCgpCmVuYWJsZXMgb25seSBoc290Zy0+
Y2xrIGJlZm9yZSBhY2Nlc3NpbmcgR09UR0NUTCBhbmQgR1VTQkNGRyB3aGVuCmxsX2h3X2VuYWJs
ZWQgaXMgZmFsc2UuICBXaXRoIFpYMjk3NTIwVjNfVVNCX1BDTEsgc3RpbGwgZ2F0ZWQsIHRob3Nl
IE1NSU8KYWNjZXNzZXMgcmV0dXJuIDAgb3IgaGFuZyB0aGUgYnVzLCBhbmQgdGhpcyBhbHNvIHNl
dHMgYW4gaW52ZXJ0ZWQgRFQgQUJJLgoKTGlzdGluZyBaWDI5NzUyMFYzX1VTQl9QQ0xLIGZpcnN0
IChmb3IgIm90ZyIpIGFuZCBaWDI5NzUyMFYzX1VTQl9XQ0xLCnNlY29uZCAoZm9yICJ1dG1pIikg
d291bGQgbWF0Y2ggdGhlIGR3YzIgYmluZGluZy4KClsgLi4uIF0KCj4gKwkJaHNpYzogdXNiQDE2
MDAwMDAgewo+ICsJCQljb21wYXRpYmxlID0gInp0ZSx6eDI5NzUyMHYzLXVzYiIsICJzbnBzLGR3
YzIiOwo+ICsJCQlyZWcgPSA8MHgwMTYwMDAwMCAweDQwMDAwPjsKPiArCQkJaW50ZXJydXB0cyA9
IDxHSUNfU1BJIDQ0IElSUV9UWVBFX0xFVkVMX0hJR0g+Owo+ICsJCQljbG9ja3MgPSA8JnRvcGNy
bSBaWDI5NzUyMFYzX0hTSUNfV0NMSz4sIDwmdG9wY3JtIFpYMjk3NTIwVjNfSFNJQ19QQ0xLPjsK
PiArCQkJY2xvY2stbmFtZXMgPSAib3RnIiwgInV0bWkiOwoKW1NldmVyaXR5OiBNZWRpdW1dCkFy
ZSB0aGUgIm90ZyIgYW5kICJ1dG1pIiBjbG9ja3MgYWxzbyBzd2FwcGVkIGhlcmUgaW4gaHNpYz8K
ClpYMjk3NTIwVjNfSFNJQ19QQ0xLIGlzIHRoZSBBSEIgYnVzIGNsb2NrIGFuZCBaWDI5NzUyMFYz
X0hTSUNfV0NMSyBpcyB0aGUKNDgwIE1IeiBVUExMIGNsb2NrIGluIGRyaXZlcnMvY2xrL3p0ZS9j
bGstengyOTc1MjB2My5jLiAgSWYgYSBib2FyZCBlbmFibGVzCmhzaWMgd2l0aCB1c2Itcm9sZS1z
d2l0Y2gsIGR3YzJfZHJkX3JvbGVfc3dfc2V0KCkgb25seSBlbmFibGVzIGhzb3RnLT5jbGsKKCJv
dGciKSBiZWZvcmUgYWNjZXNzaW5nIEdPVEdDVEwgYW5kIEdVU0JDRkcgd2hlbiBsbF9od19lbmFi
bGVkIGlzIGZhbHNlLgoKV2l0aCBaWDI5NzUyMFYzX0hTSUNfUENMSyBzdGlsbCBnYXRlZCwgdGhv
c2UgTU1JTyByZWFkcyByZXR1cm4gMCBvciBoYW5nCnRoZSBidXMuICBMaXN0aW5nIFpYMjk3NTIw
VjNfSFNJQ19QQ0xLIGZpcnN0IChmb3IgIm90ZyIpIGFuZApaWDI5NzUyMFYzX0hTSUNfV0NMSyBz
ZWNvbmQgKGZvciAidXRtaSIpIHdvdWxkIG1hdGNoIHRoZSBkd2MyIGJpbmRpbmcuCgotLSAKU2Fz
aGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjcwMTAy
LXp4Mjl1c2ItdjMtMC0yZmFmN2VmNWZkOGZAZ21haWwuY29tP3BhcnQ9NgoKLS0gCmxpbnV4LXBo
eSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0
cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
