Delivery-date: Fri, 18 Dec 2026 14:23:39 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xeXvv-003FSw-0W
	for lore@lore.pengutronix.de;
	Fri, 18 Dec 2026 14:23:39 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id A1AF0205BE0
	for <lore@pengutronix.de>; Fri, 18 Dec 2026 14:23:38 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=c4IwIOmX;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zIy47a25;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797600219; a=rsa-sha256;
	cv=none;
	b=Q+cqiLDQII9DqAAMqU2GgBwSLsskLOp4QfcbwHJs9VBlMKl99D1f8WC3X5O7bcRTOmjuw2
	qICUqOaWYbWq0m6qKeGxL5caA9G99xUYl/CAp7O9RAu07abh3F9eDjN5PD84epy+q2yp+B
	5exlYUdU6b2CYUEBN0wa27dVfh2JBegFQrx83u7HTMFgjaDmHyjb86fGBO8KmZD+2VuN8e
	EPX1TDvhILEC1CVE5ngSjj1nm8w0Y+GMFlAZd1cJLhD7MysRVwtw+hFMMhVii0B31fMQr8
	fSPZs7HuCHF+eL2jy1H2phddZGzP3/nv35QtbN43Su/xBhmLn0sZGZ9pOlXEkw==
ARC-Authentication-Results: i=1;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=c4IwIOmX;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=zIy47a25;
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797600219;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=FrLCY/i0gQuZcguipAKA5r5354f96L9PIQlbnpuXrxI=;
	b=eqqJwdT7VGmxxYzRAUoeMhaZUPOcuU753UzPtaSr+pXW/bZJolDaN4B6qd4MdXIekqv9aa
	aywGmPZSMAiHJiWJEd+wMoTIYTkv8QTB5IXsWqcalRPvvbJim2QmRS9Pm+JgaqokBREyoJ
	zFYVFj+f0jC78NKzAL3WaoPOhwN1OdPyDh3wFJpYuMXPrsJ+dYximC6svUw/+8HtoAjMo3
	PlP4gWy73BJk+xiLP8oZvL4/BIi3etLP4HxQL+wzZ0u6XX5Bt7TAqByi3C40ml+Giy/OMs
	yDVRDTdkTUmwzyVWsyKTpgOXeriU+JHo8OLThZsuN1CPbyX0Jhk5prTiQrDtfw==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=FrLCY/i0gQuZcguipAKA5r5354f96L9PIQlbnpuXrxI=; b=c4IwIOmXmIol5O
	Z81mdIIKv3rkpuG8uVIA/TzFJVr/5LYCG1DEfHWWCwXSay7YTG+obPUEQQUTQNygi2wJRW5I3P/ni
	JOgKfEiHx4MJpSXP7Ndtz5uyMn3UbSa7xdHV7Km0vXG/GtQL8TcYxyGeB4KpJTqO6GGzGAlYQ6rNm
	dNyCOfr3NyZ8bClTtO5/L6cl/n4arkl7AAWGJgPTzhpih5TR5RCRkFaWDKy5c750mOa7cLLxvX09j
	jjAsoAuE8Ulm1dC/VnkNOvUsLoRdqhwFfsaKgpoieYt6oJ6eWR5acUn6hSxyDk3ZXm6NjMBIwoO3l
	8TAz6u46GOzoh/wJxphA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXux-00000002Z3F-0gfZ;
	Fri, 18 Dec 2026 13:22:39 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXuv-00000002Z04-1Lwa
	for barebox@lists.infradead.org;
	Fri, 18 Dec 2026 13:22:38 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso2688181a12.1
        for <barebox@lists.infradead.org>; Fri, 18 Dec 2026 05:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797600155; x=1798204955; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FrLCY/i0gQuZcguipAKA5r5354f96L9PIQlbnpuXrxI=;
        b=zIy47a25XqxaNLR6yoYlO3sJTpyUjtnDrkvq8h/RQ02Y3p/+zUZx7jS+Cqte7yLxjS
         5jcxtEdAJbgpiZ27iw/nyBZaF6UJyQTSFvoQnE4Ao4TmVJjGC9iy1uQa/HXYgKKkhWpM
         btekyW7c820hxteYw4NG6ywFtTJbfoMixVMxQB8e0wvD2UEIeRTeV5i1Fv8orVHUXq5G
         mEvRuKRMU9NMfzR7RpSFOc9SAcbEs54rDkz5UC1OQrXm0rzvb+XZkPIKl6ycrrLLYvtx
         t60Qm6+Id0OaWUEuOxLBo+g8J+Jfe2I+E9oWfKWAJkj3oXs5RBs2erfDfk3jyTMO1U7j
         yopg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600155; x=1798204955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FrLCY/i0gQuZcguipAKA5r5354f96L9PIQlbnpuXrxI=;
        b=BoOuwG6OPbvaVeemkkwbRFWGGV0phErxya12L7KUgCphpGeMVMAR3kx6eb33gvdgyO
         JTZhnrjbUzrxIdDH+eKPdk1dGm2jc4KCCvVWzCL1tbcLneHLfEWtsxeq27go+QsTu8/W
         oFTZoFa+brgmY4tn+tc+7c137Jkatft1ONOOjgK8pHRSy+pSFR2qFMOmoQC0mKSfoHmv
         bbZFiFYbV8oPu2bvfJ2P450vxevBX+1v7rI67QCr5o1jRmMnk9oDLaQdcPX8U7SIvvls
         b6sjeFhgwvyTTtGG6Ru+yUaJQfWSDmNg7+cWaB9qQYZ/PB+eJr0A4UNw3oINHtRwAhlu
         9jow==
X-Gm-Message-State: AB4q+uEw4FdU7GiLXOJyO89GVwhzkj78rtGMOYKT54bm+N6pAM6bz623
	i448byqOPjO4MOtOED5W6bKXBhcPpy+uICydlzzL3SUkG/ypgH7X4lMDPY3rZo1q
X-Gm-Gg: AZFdTZdRe6KqMT/PEWRTWJ5WqGnuP7cUtAl9FdORSzMt9IPZn5cAD0Kvaxieq7OlcuD
	OEuvWU8ETwnsKgeEEhILOhEzZtXfFbJ1WsoSJXhz3kPW/zvTgzAvFfA9CVnOKPA30GoDIy+CzOi
	gR3evpPZqvEQgW0S2uXsVieZtv7vP+PA5qWNW4M4VBvn48pVhUL2avLQhEUaFnDGk0+3zWfxthw
	rtza/LT7Z4zSxDTIO3/7vesBt0V2SObYtqbPcjZR/8Ndp7ZWsZXY8XFLD7mBRkqy5FWeUUJ3i+i
	M0skKJx7dX8R8cfjimpZ0bad4lETwUmqWBMfaJYJFJZmL5H3FuUKRzz2B7XTxAVUbLKgztF3GLr
	Cn6sYcVzU5FhTuA3VAm4g0zN9k3MqOcpUwdsR0zbLbTOgEgOspXvqc23DGCEISiF6RNbkDP3fGJ
	c4Ou9qbHhoVQfH/udlMVreEnTCSVjD4c9S4rTyh6RjWzJef+pPmq7bzD+cflHj2dr1EwtP01yaw
	yycvkxKCpIPCQeDr+lU2iuYEop/WuzpG9W6CUgFj2/NeySqrs+jUOg1vd7eTNNFO1bKuJV7lIdC
	nK/nzDaRETr9BxKVR/YpRNWSrFKIYLCddz7vJYN1vJ2uIDU5NFCXsjlNpDj+MPyq67ODxoNMBPR
	j5cAcrZfo5wBTrhQ=
X-Received: by 2002:a05:6402:42d0:b0:6b8:7775:515b with SMTP id 4fb4d7f45d1cf-6ccaeec682bmr1480048a12.8.1797600155104;
        Fri, 18 Dec 2026 05:22:35 -0800 (PST)
Received: from gentoo ([185.119.3.191])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecc2063730sm7695938f8f.46.2026.12.18.05.22.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:22:34 -0800 (PST)
From: Alexander Shiyan <eagle.alexander923@gmail.com>
To: barebox@lists.infradead.org
Cc: Alexander Shiyan <eagle.alexander923@gmail.com>
Subject: [PATCH v2 06/14] powerpc: mpc85xx: align the debug marker without masking the location counter
Date: Fri, 18 Dec 2026 16:22:12 +0300
Message-ID: <20261218132220.1828138-7-eagle.alexander923@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
References: <20261218132220.1828138-1-eagle.alexander923@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_052237_393656_CE995786 
X-CRM114-Status: GOOD (  11.40  )
X-Spam-Score: 1.5 (+)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  The exception vectors end with . = . + (0x100 - ( . & 0xff
    )) /* align for debug */ which steps the location counter to the next 0x100
    boundary. The clang integrated assembler does not accept '&' applied directly
    to '.', because the location counter is not an absolute expression ther [...]
    
 
 Content analysis details:   (1.5 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  3.3 RCVD_IN_SBL_CSS        RBL: Received via a relay in Spamhaus SBL-CSS
                             [185.119.3.191 listed in zen.spamhaus.org]
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2a00:1450:4864:20:0:0:0:535 listed in]
                             [list.dnswl.org]
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: A1AF0205BE0
X-Spamd-Result: default: False [-8.61 / 15.00];
	KNOWN_LIST_ID(-5.00)[barebox.lists.infradead.org];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	RECEIVED_SPAMHAUS_XBL(1.00)[185.119.3.191:received];
	RECEIVED_SPAMHAUS_CSS(1.00)[185.119.3.191:received];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	R_MISSING_CHARSET(0.50)[];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	MAILLIST(-0.20)[mailman];
	MIME_GOOD(-0.10)[text/plain];
	BAD_REP_POLICIES(0.10)[];
	HAS_LIST_UNSUB(-0.01)[];
	RCPT_COUNT_TWO(0.00)[2];
	RECEIVED_SPAMHAUS_PBL(0.00)[185.119.3.191:received];
	RCVD_COUNT_THREE(0.00)[4];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=1];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FREEMAIL_CC(0.00)[gmail.com];
	TAGGED_RCPT(0.00)[];
	R_SPF_ALLOW(0.00)[+mx:c];
	FORGED_SENDER_MAILLIST(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	NEURAL_HAM(-0.00)[-1.000];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim];
	DMARC_POLICY_ALLOW(0.00)[gmail.com,none];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	RCVD_IN_DNSWL_NONE(0.00)[2a00:1450:4864:20::535:received];
	FORGED_RECIPIENTS_MAILLIST(0.00)[]
X-Rspamd-Action: no action
X-Stat-Signature: erc6ebkuecbobn1t4gstbx8oanopn8o8

The exception vectors end with

  . = . + (0x100 - ( . & 0xff ))	/* align for debug */

which steps the location counter to the next 0x100 boundary. The clang
integrated assembler does not accept '&' applied directly to '.', because
the location counter is not an absolute expression there:

  error: expected assembly-time absolute expression
   . = . + (0x100 - ( . & 0xff ))
       ^

Stepping one byte forward and aligning reproduces the original value. Both
assemblers then place the following code at the same address, which was
checked for the aligned case (0x1000 stays 0x1000) and the unaligned one
(0xfa4 becomes 0x1000).

Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
---
 arch/powerpc/cpu-85xx/start.S | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/arch/powerpc/cpu-85xx/start.S b/arch/powerpc/cpu-85xx/start.S
index 6d2fb06c20..10b845f877 100644
--- a/arch/powerpc/cpu-85xx/start.S
+++ b/arch/powerpc/cpu-85xx/start.S
@@ -624,7 +624,14 @@ _end_back:
 	.globl	_end_of_vectors
 _end_of_vectors:
 
-	. = . + (0x100 - ( . & 0xff ))	/* align for debug */
+	/*
+	 * Clang's integrated assembler rejects '&' applied directly to '.',
+	 * because the location counter is not an absolute expression there.
+	 * Step past the label and align instead: this advances to the next
+	 * 0x100 boundary, which is what the original expression computed.
+	 */
+	. = . + 1
+	.balign 0x100		/* align for debug */
 
 /*
  * This code finishes saving the registers to the exception frame
-- 
2.56.1



